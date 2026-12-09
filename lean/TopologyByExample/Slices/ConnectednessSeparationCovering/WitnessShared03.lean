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
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteChains
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.HewittBernsteinTPD
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittCondensedComb
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.KModifiedHewittCorkscrew
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.MixedRay
public import TopologyByExample.Spaces.Mysior
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SineCurves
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
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HalfDiscArcs
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteFactorArcs
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MysiorMetacompact
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathlessCone
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SineCurveArcs
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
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
public import TopologyByExample.Theorems.UpperPlaneMetacompactExamples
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
namespace TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared03
open TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Core
theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
theorem fact1 : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
theorem fact2 : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
theorem fact3 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact4 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact5 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
theorem fact6 : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
theorem fact7 : TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic4 _ _ _ fact1 fact6 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact8 : CompletelyRegularSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact9 : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact10 : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact11 : CountablyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact12 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact13 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact14 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
theorem fact15 : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact16 : T1Space TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition17 : Nonempty TopologyByExample.AlexandroffSquare := by
  have h24 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  exact h24
theorem fact18 : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare :=
  have _h25 : Nonempty TopologyByExample.AlexandroffSquare := condition17
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact19 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic6 _ _ fact5 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact20 : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact21 : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact22 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact23 : NormalSpace TopologyByExample.AlexandroffSquare :=
  propLogic4 _ _ _ fact1 fact6 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact24 : ParacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact25 : R0Space TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact26 : ¬(Subsingleton TopologyByExample.AlexandroffSquare) :=
  propLogic6 _ _ fact15 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact27 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) :=
  propLogic28 _ _ _ fact0 fact26 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact28 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic31 _ _ _ fact8 fact20 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact29 : T0Space TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact30 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic35 _ _ _ fact10 fact15 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact31 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic31 _ _ _ fact9 fact26 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact32 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic6 _ _ fact30 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact33 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic34 _ _ _ fact25 fact20 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact34 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic35 _ _ _ fact10 fact20 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact35 : T2Space TopologyByExample.Balogh.Arcs := inferInstance
theorem fact36 : PreconnectedSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact37 : LocallyPathConnectedSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact38 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic44 _ _ _ fact36 fact37 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact39 : TopologyByExample.ArcConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic32 _ _ _ fact35 fact38 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact40 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Arcs) := TopologyByExample.Balogh.not_countablyMetacompactArcs
theorem fact41 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic6 _ _ fact40 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact42 : ¬(SigmaCompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic11 _ _ _ fact35 fact41 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact43 : ¬(CompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact44 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic6 _ _ fact40 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact45 : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Arcs) :=
  propLogic6 _ _ fact44 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact46 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact47 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact46 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact48 : CompletelyNormalSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact49 : NormalSpace TopologyByExample.Balogh.Arcs :=
  propLogic7 _ _ fact48 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact50 : T1Space TopologyByExample.Balogh.Arcs :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact51 : R0Space TopologyByExample.Balogh.Arcs :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact52 : CompletelyRegularSpace TopologyByExample.Balogh.Arcs :=
  propLogic9 _ _ _ fact49 fact51 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact53 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Balogh.Arcs) :=
  propLogic6 _ _ fact44 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact54 : ¬(DiscreteTopology TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact55 : T0Space TopologyByExample.Balogh.Arcs :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact56 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Balogh.Arcs :=
  propLogic4 _ _ _ fact52 fact55 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Balogh.Arcs)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition57 : Nonempty TopologyByExample.Balogh.Arcs := by
  have h94 : Nonempty TopologyByExample.Balogh.Arcs := inferInstance
  exact h94
theorem fact58 : TopologyByExample.HasClosedPoint TopologyByExample.Balogh.Arcs :=
  have _h95 : Nonempty TopologyByExample.Balogh.Arcs := condition57
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact59 : ¬(IndiscreteTopology TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact60 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic32 _ _ _ fact35 fact37 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact61 : LocallyConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact62 : ¬(ParacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic6 _ _ fact44 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact63 : RegularSpace TopologyByExample.Balogh.Arcs :=
  propLogic7 _ _ fact52 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact64 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Arcs) :=
  propLogic33 _ _ _ fact60 fact54 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact65 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic31 _ _ _ fact52 fact59 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact66 : ¬(Subsingleton TopologyByExample.Balogh.Arcs) :=
  propLogic6 _ _ fact54 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact67 : ¬(TotallyDisconnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic35 _ _ _ fact36 fact54 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact68 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic34 _ _ _ fact37 fact54 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact69 : ¬(TotallySeparatedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic6 _ _ fact67 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact70 : T25Space TopologyByExample.Balogh.Arcs :=
  propLogic7 _ _ fact56 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact71 : ¬(ZeroDimensionalSpace TopologyByExample.Balogh.Arcs) :=
  propLogic35 _ _ _ fact61 fact45 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact72 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact73 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact74 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact73 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition75 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h128 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h128
theorem fact76 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h129 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition75
  propLogic6 _ _ fact74 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact77 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic25 _ _ _ fact72 fact76 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact78 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact77 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact79 : ¬(BaireSpace TopologyByExample.BernsteinPlane.carrier) :=
  have _h134 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition75
  propLogic1 _ _ fact73 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact80 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact81 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact82 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ fact79 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact83 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact84 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact85 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact86 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact87 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact88 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic9 _ _ _ fact86 fact87 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact89 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact90 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact91 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic9 _ _ _ fact88 fact90 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact92 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact93 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact94 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact95 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact96 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic13 _ _ _ fact95 fact80 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact97 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact98 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact99 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact100 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h169 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition75
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact101 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact102 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact103 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic130 _ _ _ _ _ fact101 fact88 fact102 fact96 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact104 : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ fact81 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact105 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact106 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic5 _ _ _ fact72 fact97 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact107 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact106 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact108 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact109 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic58 _ _ _ fact99 fact76 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact110 : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic35 _ _ _ fact92 fact97 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact111 : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ fact110 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact112 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ fact99 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact113 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic35 _ _ _ fact105 fact80 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact114 : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic35 _ _ _ fact92 fact104 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition115 : Nonempty TopologyByExample.LongLine := by
  have h198 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h198
theorem fact116 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h199 : Nonempty TopologyByExample.LongLine := condition115
  propLogic22 _ («conditional_rule.closed-extension-not-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact117 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact118 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic23 _ _ fact117 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongLine)))
theorem fact119 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h206 : Nonempty TopologyByExample.LongLine := condition115
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongLine)))
theorem fact120 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact119 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact121 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact120 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact122 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact123 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h214 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h213 : T2Space TopologyByExample.LongLine := propLogic7 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact122 h214
    exact h213
theorem fact124 : T1Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact123 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition125 : Nontrivial TopologyByExample.LongLine := by
  have h216 : Nontrivial TopologyByExample.LongLine := inferInstance
  exact h216
theorem fact126 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h217 : Nontrivial TopologyByExample.LongLine := condition125
  propLogic45 _ _ fact124 («conditional_rule.closed-extension-not-normal» (X := (TopologyByExample.LongLine)))
theorem fact127 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact126 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact128 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h222 : Nonempty TopologyByExample.LongLine := condition115
  propLogic22 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.LongLine)))
theorem fact129 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact130 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic24 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact131 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic0 _ _ fact130 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact132 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact133 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact134 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic29 _ _ fact133 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact135 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic7 _ _ fact134 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact136 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic0 _ _ fact135 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact137 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h239 : Nonempty TopologyByExample.LongLine := condition115
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongLine)))
theorem fact138 : ¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact137 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact139 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic6 _ _ fact119 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact140 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact139 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact141 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h248 : Nonempty TopologyByExample.LongLine := condition115
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact142 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact143 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic24 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.LongLine)))
theorem fact144 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h254 : Nonempty TopologyByExample.LongLine := condition115
  propLogic22 _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact145 : ¬(ParacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic34 _ _ _ fact134 fact118 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact146 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h259 : Nonempty TopologyByExample.LongLine := condition115
  propLogic22 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact147 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact148 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact149 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact150 : ¬(DiscreteTopology TopologyByExample.LongLine) :=
  propLogic1 _ _ fact149 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact151 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongLine) :=
  propLogic33 _ _ _ fact147 fact150 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact152 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic23 _ _ fact151 («conditional_rule.closed-extension-scattered» (X := (TopologyByExample.LongLine)))
theorem fact153 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic7 _ _ fact143 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact154 : T0Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact155 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic29 _ _ fact154 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongLine)))
theorem fact156 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h276 : Nonempty TopologyByExample.LongLine := condition115
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongLine)))
theorem fact157 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h279 : Nonempty TopologyByExample.LongLine := condition115
  propLogic22 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact158 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic6 _ _ fact156 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact159 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h284 : Nonempty TopologyByExample.LongLine := condition115
  propLogic22 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.LongLine)))
theorem fact160 : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.arcConnectedSpace
theorem fact161 : ¬(CompactSpace TopologyByExample.CofiniteRealChain) := TopologyByExample.CofiniteRealChain.not_compactSpace
theorem fact162 : ParacompactSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.paracompactSpace
theorem fact163 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.stronglyConnectedSpace
theorem fact164 : TopologyByExample.PseudocompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact165 : T1Space TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.t1Space
theorem fact166 : ¬(CountablyCompactSpace TopologyByExample.CofiniteRealChain) :=
  propLogic5 _ _ _ fact162 fact161 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact167 : ¬(∀ s : Set TopologyByExample.CofiniteRealChain, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic5 _ _ _ fact165 fact166 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRealChain)) (h2 := h2))
theorem fact168 : ¬(NormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic11 _ _ _ fact164 fact167 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact169 : ¬(T2Space TopologyByExample.CofiniteRealChain) :=
  propLogic33 _ _ _ fact162 fact168 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact170 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact169 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact171 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact172 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact173 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact162 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact174 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogic136 _ _ _ _ fact164 fact173 fact166 (fun _ _ _ ↦ «conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact175 : PreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact176 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact173 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact177 : ¬(IndiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact161 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact178 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic35 _ _ _ fact175 fact177 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact179 : ¬(DiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact178 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact180 : ¬(Finite TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact161 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact181 : ¬(Subsingleton TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact180 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact182 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRealChain) :=
  propLogic13 _ _ _ fact163 fact181 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition183 : Nonempty TopologyByExample.CofiniteRealChain := by
  have h323 : Nonempty TopologyByExample.CofiniteRealChain := inferInstance
  exact h323
theorem fact184 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteRealChain :=
  have _h324 : Nonempty TopologyByExample.CofiniteRealChain := condition183
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact185 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic7 _ _ fact160 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact186 : ¬(PreirreducibleSpace TopologyByExample.CofiniteRealChain) :=
  propLogic33 _ _ _ fact173 fact166 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact187 : TopologyByExample.MetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact162 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact188 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic34 _ _ _ fact187 fact161 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact189 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CofiniteRealChain) :=
  propLogic137 _ _ _ _ fact185 fact186 fact188 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRealChain)) (h3 := h3))
theorem fact190 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.locallyArcConnectedSpace
theorem fact191 : LocallyPathConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic7 _ _ fact190 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact192 : LocallyConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact193 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact172 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact194 : ¬(RegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogic33 _ _ _ fact162 fact168 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact195 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CofiniteRealChain) :=
  propLogic28 _ _ _ fact160 fact181 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact196 : T0Space TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact197 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic35 _ _ _ fact175 fact181 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact198 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic31 _ _ _ fact185 fact181 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact199 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact197 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact200 : ¬(T25Space TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact169 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact201 : TopologyByExample.ArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.arcConnectedSpace_real_prod_indiscrete
theorem fact202 : TopologyByExample.ArcConnectedSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact203 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact204 : CompletelyRegularSpace ℝ :=
  propLogic0 _ _ fact203 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact205 : RegularSpace ℝ :=
  propLogic7 _ _ fact204 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact206 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact207 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact206 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact208 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact209 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact208 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact210 : RegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic12 _ _ _ fact205 fact209 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact211 : RegularSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic29 _ _ fact210 («conditional_rule.countable-power-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact212 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact213 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic7 _ _ fact212 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact214 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact215 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact214 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact216 : LindelofSpace ℝ :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
theorem fact217 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic12 _ _ _ fact213 fact216 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
theorem fact218 : SecondCountableTopology ℝ :=
  propLogic4 _ _ _ fact213 fact217 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℝ)))
theorem fact219 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact220 : SecondCountableTopology (ℝ × WithTopology Bool ⊤) :=
  propLogic12 _ _ _ fact218 fact219 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact221 : SecondCountableTopology (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic29 _ _ fact220 («conditional_rule.countable-power-second-countable» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact222 : HereditarilyLindelofSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact223 : PerfectlyNormalSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic68 _ _ _ fact211 fact222 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact224 : CompletelyNormalSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact225 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h398 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h398
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h398
    exact (not_subsingleton X))
theorem fact226 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic35 _ _ _ fact206 fact225 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition227 : Nonempty ℝ := by
  have h400 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition228 : Nonempty (WithTopology Bool ⊤) := by
  have h403 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h403
  have h402 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h403
    exact (inferInstance))
  exact h402
theorem fact229 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h401 : Nonempty ℝ := condition227
  have _h404 : Nonempty (WithTopology Bool ⊤) := condition228
  propLogic62 _ _ _ fact226 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact230 : ¬(T0Space (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic23 _ _ fact229 («conditional_rule.countable-power-t0» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact231 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact206 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact232 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic27 _ _ _ fact206 fact225 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact233 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic34 _ _ _ fact231 fact232 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact234 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h415 : Nonempty ℝ := condition227
  have _h416 : Nonempty (WithTopology Bool ⊤) := condition228
  propLogic62 _ _ _ fact233 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact235 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic23 _ _ fact234 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact236 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
theorem fact237 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
theorem fact238 : T25Space TopologyByExample.HalfDisc :=
  propLogic7 _ _ fact237 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
theorem fact239 : T2Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact238 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
theorem fact240 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
theorem fact241 : TopologyByExample.ArcConnectedSpace TopologyByExample.HalfDisc :=
  propLogic32 _ _ _ fact239 fact240 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact242 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
theorem fact243 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact242 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
theorem fact244 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic27 _ _ _ fact240 fact243 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact245 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
theorem fact246 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact242 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
theorem fact247 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact246 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
theorem fact248 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
theorem fact249 : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact248 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
theorem fact250 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact249 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact251 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact250 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
theorem fact252 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
theorem fact253 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic79 _ _ _ fact252 fact245 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
theorem fact254 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact253 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
theorem fact255 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact249 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact256 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact240 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact257 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.countablyMetacompactSpace
theorem fact258 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HalfDisc) :=
  propLogic79 _ _ _ fact252 fact245 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
theorem fact259 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact250 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
theorem fact260 : T1Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact239 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HalfDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition261 : Nonempty TopologyByExample.HalfDisc := by
  have h456 : Nonempty TopologyByExample.HalfDisc := inferInstance
  exact h456
theorem fact262 : TopologyByExample.HasClosedPoint TopologyByExample.HalfDisc :=
  have _h457 : Nonempty TopologyByExample.HalfDisc := condition261
  propLogic0 _ _ fact260 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HalfDisc)))
theorem fact263 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.locallyArcConnectedSpace
theorem fact264 : LocallyPathConnectedSpace TopologyByExample.HalfDisc :=
  propLogic7 _ _ fact263 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact265 : LocallyConnectedSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact266 : ¬(ParacompactSpace TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact258 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HalfDisc)))
theorem fact267 : ¬(PerfectlyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact258 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HalfDisc)))
theorem fact268 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HalfDisc) :=
  propLogic28 _ _ _ fact240 fact243 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact269 : T0Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact260 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
theorem fact270 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic35 _ _ _ fact256 fact259 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
theorem fact271 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic34 _ _ _ fact264 fact259 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
theorem fact272 : ¬(TotallySeparatedSpace TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact270 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HalfDisc)))
theorem fact273 : ¬(ZeroDimensionalSpace TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact255 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact274 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.totallyPathDisconnectedSpace
theorem fact275 : ¬(Subsingleton TopologyByExample.HewittBernsteinTPD.Space) := TopologyByExample.HewittBernsteinTPD.not_subsingleton
theorem fact276 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic25 _ _ _ fact274 fact275 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact277 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact276 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact278 : RegularSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.regularSpace
theorem fact279 : T1Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact280 : T0Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic0 _ _ fact279 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact281 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.stronglyConnectedSpace
theorem fact282 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic13 _ _ _ fact281 fact275 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact283 : ¬(CompletelyRegularSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic2 _ _ _ fact280 fact282 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact284 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic33 _ _ _ fact278 fact283 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact285 : ¬(CompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact284 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact286 : LocallyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.locallyConnectedSpace
theorem fact287 : PreconnectedSpace TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic0 _ _ fact281 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact288 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic28 _ _ _ fact287 fact276 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact289 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic27 _ _ _ fact286 fact288 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact290 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic6 _ _ fact276 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact291 : ¬(NormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic27 _ _ _ fact281 fact290 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact292 : ¬(CompletelyNormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact291 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact293 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.countablyMetacompactSpace
theorem fact294 : ¬(DiscreteTopology TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic58 _ _ _ fact287 fact275 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition295 : Nonempty TopologyByExample.HewittBernsteinTPD.Space := by
  have h510 : Nonempty TopologyByExample.HewittBernsteinTPD.Space := inferInstance
  exact h510
theorem fact296 : TopologyByExample.HasClosedPoint TopologyByExample.HewittBernsteinTPD.Space :=
  have _h511 : Nonempty TopologyByExample.HewittBernsteinTPD.Space := condition295
  propLogic0 _ _ fact279 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact297 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic27 _ _ _ fact286 fact276 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact298 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact288 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact299 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic6 _ _ fact282 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact300 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact299 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact301 : ¬(ParacompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic11 _ _ _ fact278 fact291 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact302 : ¬(PerfectlyNormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic6 _ _ fact292 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact303 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic35 _ _ _ fact287 fact275 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact304 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic27 _ _ _ fact279 fact303 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact305 : T25Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic12 _ _ _ fact280 fact278 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact306 : T2Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic0 _ _ fact305 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact307 : ¬(TotallySeparatedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic6 _ _ fact282 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact308 : ¬(ZeroDimensionalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic31 _ _ _ fact280 fact307 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact309 : T2Space TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.t2Space
theorem fact310 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.pathPreconnectedSpace
theorem fact311 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogic32 _ _ _ fact309 fact310 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact312 : RegularSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.regularSpace
theorem fact313 : T1Space TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact309 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact314 : T0Space TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact313 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact315 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.stronglyConnectedSpace
theorem fact316 : ¬(Subsingleton TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_subsingleton
theorem fact317 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedComb) :=
  propLogic13 _ _ _ fact315 fact316 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact318 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedComb) :=
  propLogic2 _ _ _ fact314 fact317 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact319 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic33 _ _ _ fact312 fact318 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact320 : ¬(CompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact319 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact321 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic6 _ _ fact317 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact322 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact321 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact323 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact322 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact324 : R0Space TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact312 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact325 : ¬(LocallyConnectedSpace TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_locallyConnectedSpace
theorem fact326 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic6 _ _ fact325 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact327 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact326 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact328 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic34 _ _ _ fact324 fact327 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact329 : ¬(NormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic27 _ _ _ fact315 fact328 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact330 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact329 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact331 : PreconnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact310 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact332 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.countablyMetacompactSpace
theorem fact333 : ¬(DiscreteTopology TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact325 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition334 : Nonempty TopologyByExample.HewittCondensedComb := by
  have h574 : Nonempty TopologyByExample.HewittCondensedComb := inferInstance
  exact h574
theorem fact335 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedComb :=
  have _h575 : Nonempty TopologyByExample.HewittCondensedComb := condition334
  propLogic0 _ _ fact313 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact336 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic31 _ _ _ fact310 fact316 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact337 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedComb) :=
  propLogic13 _ _ _ fact313 fact336 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact338 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact326 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact339 : ¬(ParacompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic11 _ _ _ fact309 fact329 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact340 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic6 _ _ fact330 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact341 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedComb) :=
  propLogic28 _ _ _ fact311 fact316 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact342 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact336 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact343 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic6 _ _ fact317 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact344 : T25Space TopologyByExample.HewittCondensedComb :=
  propLogic12 _ _ _ fact314 fact312 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact345 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic31 _ _ _ fact314 fact343 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact346 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
theorem fact347 : PreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact346 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact348 : T2Space TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.t2Space
theorem fact349 : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
theorem fact350 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic32 _ _ _ fact348 fact349 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact351 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic84 _ _ _ _ fact347 fact350 fact348 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact352 : T1Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact353 : LocallyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact349 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact354 : ¬(Subsingleton TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_subsingleton
theorem fact355 : ¬(PreirreducibleSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic2 _ _ _ fact348 fact354 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact356 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic86 _ _ _ _ fact352 fact353 fact355 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact357 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
theorem fact358 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic6 _ _ fact357 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact359 : ¬(SigmaCompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic11 _ _ _ fact348 fact358 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact360 : ¬(CompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact359 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact361 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic6 _ _ fact357 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact362 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic6 _ _ fact361 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact363 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact362 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact364 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact363 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact365 : TopologyByExample.PseudocompactSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact346 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact366 : ¬(CountablyCompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact361 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact367 : ¬(∀ s : Set TopologyByExample.HewittCondensedRudinArc, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic5 _ _ _ fact352 fact366 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.HewittCondensedRudinArc)) (h2 := h2))
theorem fact368 : ¬(NormalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic11 _ _ _ fact365 fact367 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact369 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact368 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact370 : T0Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact352 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact371 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic13 _ _ _ fact346 fact354 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact372 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic2 _ _ _ fact370 fact371 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact373 : ¬(DiscreteTopology TopologyByExample.HewittCondensedRudinArc) :=
  propLogic58 _ _ _ fact347 fact354 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition374 : Nonempty TopologyByExample.HewittCondensedRudinArc := by
  have h644 : Nonempty TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h644
theorem fact375 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedRudinArc :=
  have _h645 : Nonempty TopologyByExample.HewittCondensedRudinArc := condition374
  propLogic0 _ _ fact352 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact376 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedRudinArc) :=
  propLogic6 _ _ fact356 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact377 : ¬(ParacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic6 _ _ fact361 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact378 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic44 _ _ _ fact347 fact349 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact379 : RegularSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.regularSpace
theorem fact380 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic35 _ _ _ fact347 fact354 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact381 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic27 _ _ _ fact352 fact380 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact382 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic34 _ _ _ fact349 fact373 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact383 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic6 _ _ fact371 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact384 : T25Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic12 _ _ _ fact370 fact379 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact385 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic31 _ _ _ fact370 fact383 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact386 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.arcConnectedSpace
theorem fact387 : ¬(ParacompactSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.CompactParacompactProfiles.hewittStarDoubledCircle_not_paracompactSpace
theorem fact388 : ¬(CompactSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact387 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact389 : ¬(T2Space TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_t2Space
theorem fact390 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact389 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact391 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact390 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact392 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.stronglyConnectedSpace
theorem fact393 : T1Space TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition394 : Nonempty TopologyByExample.HewittStarDoubledCircle := by
  have h675 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  exact h675
theorem fact395 : TopologyByExample.HasClosedPoint TopologyByExample.HewittStarDoubledCircle :=
  have _h676 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition394
  propLogic0 _ _ fact393 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact396 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic34 _ _ _ fact395 fact388 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact397 : ¬(NormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic27 _ _ _ fact392 fact396 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact398 : ¬(CompletelyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact397 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact399 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem fact400 : ¬(IndiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic58 _ _ _ fact386 fact399 (fun _ _ ↦ «conditional_rule.indiscrete-arc-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact401 : ¬(CompletelyRegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic25 _ _ _ fact392 fact400 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact402 : PreconnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic0 _ _ fact392 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact403 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.countablyMetacompactSpace
theorem fact404 : ¬(DiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact399 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact405 : ¬(T25Space TopologyByExample.HewittStarDoubledCircle) :=
  propLogic6 _ _ fact389 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact406 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact405 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact407 : LocallyPathConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.locallyPathConnectedSpace
theorem fact408 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic34 _ _ _ fact407 fact404 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact409 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittStarDoubledCircle) :=
  propLogic13 _ _ _ fact393 fact408 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact410 : LocallyConnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic0 _ _ fact407 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact411 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic7 _ _ fact386 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact412 : ¬(PerfectlyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic6 _ _ fact398 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact413 : T0Space TopologyByExample.HewittStarDoubledCircle :=
  propLogic0 _ _ fact393 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact414 : ¬(RegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic13 _ _ _ fact413 fact405 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact415 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic35 _ _ _ fact402 fact404 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact416 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic27 _ _ _ fact393 fact415 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact417 : ¬(TotallySeparatedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic6 _ _ fact389 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact418 : ¬(ZeroDimensionalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic31 _ _ _ fact413 fact417 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact419 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact420 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h720 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h719 : T2Space TopologyByExample.LongRay := propLogic7 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact419 h720
    exact h719
theorem fact421 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact420 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact422 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic29 _ _ fact421 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition423 : Nonempty (OnePoint TopologyByExample.LongRay) := by
  have h723 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  exact h723
theorem fact424 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  have _h724 : Nonempty (OnePoint TopologyByExample.LongRay) := condition423
  propLogic0 _ _ fact422 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact425 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact426 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ fact425 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact427 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic37 _ _ _ fact424 fact426 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact428 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic45 _ _ fact424 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact429 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h734 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h733 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact419 h734
    exact h733
theorem fact430 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact431 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic50 _ _ _ _ fact429 fact420 fact430 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact432 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic36 _ _ _ fact424 fact431 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact433 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic54 _ _ _ _ fact420 fact430 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact434 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic36 _ _ _ fact424 fact433 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact435 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact436 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact437 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact436 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact438 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic52 _ _ _ fact435 fact437 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
theorem fact439 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic36 _ _ _ fact424 fact438 («conditional_rule.indiscrete-loop-blowup-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact440 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic38 _ _ fact424 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact441 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic6 _ _ fact440 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact442 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic6 _ _ fact441 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact443 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic6 _ _ fact442 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact444 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic1 _ _ fact443 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact445 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic24 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact446 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic6 _ _ fact428 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact447 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic38 _ _ fact424 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact448 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic28 _ _ _ fact438 fact425 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact449 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic49 _ _ _ fact424 fact448 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact450 : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic54 _ _ _ _ fact420 fact430 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem fact451 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic39 _ _ _ fact424 fact450 («conditional_rule.indiscrete-loop-blowup-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact452 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic49 _ _ _ fact424 fact425 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact453 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic54 _ _ _ _ fact420 fact430 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact454 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic39 _ _ _ fact424 fact453 («conditional_rule.indiscrete-loop-blowup-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact455 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact456 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition457 : Nonempty TopologyByExample.KirchSpace := by
  have h779 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h779
theorem fact458 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h780 : Nonempty TopologyByExample.KirchSpace := condition457
  propLogic6 _ _ fact456 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact459 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic13 _ _ _ fact455 fact458 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact460 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact461 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact462 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic115 _ _ _ _ fact460 fact461 fact458 (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact463 : Cardinal.mk TopologyByExample.KirchSpace < Cardinal.continuum :=
  propLogic0 _ _ fact455 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.KirchSpace)))
theorem fact464 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
theorem fact465 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact466 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact465 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact467 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic138 _ _ _ _ fact464 fact460 fact466 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact468 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact467 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact469 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact466 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact470 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact469 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact471 : T1Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact460 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact472 : R0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact471 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact473 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact466 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact474 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic11 _ _ _ fact472 fact473 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact475 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact474 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact476 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact477 : TopologyByExample.MetacompactSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ _ fact455 fact471 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem fact478 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact477 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem fact479 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic58 _ _ _ fact476 fact458 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact480 : ¬(T25Space TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_t25Space
theorem fact481 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact480 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact482 : TopologyByExample.HasClosedPoint TopologyByExample.KirchSpace :=
  have _h816 : Nonempty TopologyByExample.KirchSpace := condition457
  propLogic0 _ _ fact471 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KirchSpace)))
theorem fact483 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.KirchSpace) :=
  propLogic6 _ _ fact462 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact484 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic31 _ _ _ fact463 fact479 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact485 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic44 _ _ _ fact455 fact471 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact486 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ _ fact485 fact479 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact487 : ¬(ParacompactSpace TopologyByExample.KirchSpace) :=
  propLogic11 _ _ _ fact460 fact474 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact488 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ _ fact460 fact459 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact489 : ¬(PerfectlyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ fact475 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact490 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic97 _ _ _ fact456 fact458 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact491 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KirchSpace :=
  propLogic44 _ _ _ fact476 fact455 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact492 : T0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact471 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact493 : ¬(TotallyDisconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic35 _ _ _ fact476 fact458 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact494 : ¬(TotallySeparatedSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact480 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact495 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ fact473 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact496 : TopologyByExample.ArcConnectedSpace TopologyByExample.MixedRay := inferInstance
theorem fact497 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.MixedRay) := TopologyByExample.MixedRay.not_countablyMetacompactSpace
theorem fact498 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MixedRay) :=
  propLogic6 _ _ fact497 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.MixedRay)))
theorem fact499 : ¬(CountablyCompactSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact498 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact500 : ¬(CompactSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact499 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MixedRay)))
theorem fact501 : ¬(T1Space TopologyByExample.MixedRay) := TopologyByExample.MixedRay.not_t1Space
theorem fact502 : ¬(T2Space TopologyByExample.MixedRay) :=
  propLogic6 _ _ fact501 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact503 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact502 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact504 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact503 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.MixedRay)))
theorem fact505 : CompletelyNormalSpace TopologyByExample.MixedRay := inferInstance
theorem fact506 : T0Space TopologyByExample.MixedRay := inferInstance
theorem fact507 : ¬(R0Space TopologyByExample.MixedRay) :=
  propLogic27 _ _ _ fact506 fact501 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact508 : ¬(RegularSpace TopologyByExample.MixedRay) :=
  propLogic6 _ _ fact507 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.MixedRay)))
theorem fact509 : ¬(CompletelyRegularSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact508 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.MixedRay)))
theorem fact510 : TopologyByExample.PathPreconnectedSpace TopologyByExample.MixedRay :=
  propLogic7 _ _ fact496 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.MixedRay)))
theorem fact511 : PreconnectedSpace TopologyByExample.MixedRay :=
  propLogic0 _ _ fact510 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MixedRay)))
theorem fact512 : ¬(DiscreteTopology TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact503 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.MixedRay)))
theorem fact513 : ¬(T25Space TopologyByExample.MixedRay) :=
  propLogic6 _ _ fact502 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact514 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact513 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.MixedRay)))
theorem fact515 : TopologyByExample.HasClosedPoint TopologyByExample.MixedRay := inferInstance
theorem fact516 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MixedRay := inferInstance
theorem fact517 : LocallyPathConnectedSpace TopologyByExample.MixedRay :=
  propLogic7 _ _ fact516 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.MixedRay)))
theorem fact518 : LocallyConnectedSpace TopologyByExample.MixedRay :=
  propLogic0 _ _ fact517 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MixedRay)))
theorem fact519 : NormalSpace TopologyByExample.MixedRay :=
  propLogic7 _ _ fact505 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MixedRay)))
theorem fact520 : ¬(ParacompactSpace TopologyByExample.MixedRay) :=
  propLogic6 _ _ fact498 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact521 : ¬(PerfectlyNormalSpace TopologyByExample.MixedRay) :=
  propLogic6 _ _ fact498 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact522 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MixedRay) :=
  propLogic33 _ _ _ fact516 fact512 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.MixedRay)))
theorem fact523 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.MixedRay) :=
  propLogic34 _ _ _ fact515 fact500 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.MixedRay)))
theorem fact524 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.MixedRay) :=
  propLogic28 _ _ _ fact519 fact523 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.MixedRay)))
theorem fact525 : ¬(TotallyDisconnectedSpace TopologyByExample.MixedRay) :=
  propLogic6 _ _ fact501 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact526 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MixedRay) :=
  propLogic6 _ _ fact501 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact527 : ¬(TotallySeparatedSpace TopologyByExample.MixedRay) :=
  propLogic6 _ _ fact502 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact528 : ¬(ZeroDimensionalSpace TopologyByExample.MixedRay) :=
  propLogic31 _ _ _ fact506 fact527 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MixedRay)))
theorem fact529 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_biconnectedSpace
theorem fact530 : ¬(CompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_compactSpace
theorem fact531 : LocallyConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.locallyConnectedSpace
theorem fact532 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_locallyPathConnectedSpace
theorem fact533 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic27 _ _ _ fact531 fact532 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact534 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_completelyNormalSpace
theorem fact535 : ¬(RegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_regularSpace
theorem fact536 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact535 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact537 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.ultraconnectedSpace
theorem fact538 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact537 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact539 : PreconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact538 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact540 : CountablyCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.countablyCompactSpace
theorem fact541 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic7 _ _ fact540 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact542 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact541 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact543 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact535 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact544 : ¬(DiscreteTopology TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact543 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact545 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact537 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact546 : ¬(Subsingleton TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic6 _ _ fact529 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact547 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic13 _ _ _ fact545 fact546 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact548 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic34 _ _ _ fact540 fact530 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact549 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic6 _ _ fact534 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact550 : ¬(T0Space TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_t0Space
theorem fact551 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact550 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact552 : ¬(T1Space TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic6 _ _ fact550 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact553 : ¬(T2Space TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic6 _ _ fact552 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact554 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic6 _ _ fact552 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact555 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic6 _ _ fact552 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact556 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic6 _ _ fact553 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact557 : ¬(T25Space TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic6 _ _ fact553 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact558 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic35 _ _ _ fact531 fact532 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact559 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.arcConnectedSpace
theorem fact560 : CompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic24 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact561 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact562 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact563 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact562 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact564 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact565 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact564 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact566 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic34 _ _ _ fact563 fact565 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact567 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic27 _ _ _ fact561 fact566 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact568 : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic53 _ _ fact567 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact569 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact570 : PreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic0 _ _ fact569 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact571 : CountablyCompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic7 _ _ fact560 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact572 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic7 _ _ fact571 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact573 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic0 _ _ fact572 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact574 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact575 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact574 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact576 : T1Space TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic15 _ _ fact575 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition577 : Nonempty TopologyByExample.OpcHewittCondensedBernsteinCone := by
  have h963 : Nonempty TopologyByExample.OpcHewittCondensedBernsteinCone := inferInstance
  exact h963
theorem fact578 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittCondensedBernsteinCone :=
  have _h964 : Nonempty TopologyByExample.OpcHewittCondensedBernsteinCone := condition577
  propLogic0 _ _ fact576 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact579 : LocallyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact580 : ¬(LocallyPathConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic64 _ _ fact564 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact581 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic25 _ _ _ fact561 fact565 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact582 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic33 _ _ _ fact562 fact581 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact583 : ¬(NormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic70 _ _ _ _ fact575 fact582 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact584 : ParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic7 _ _ fact560 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact585 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic7 _ _ fact559 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact586 : ¬(RegularSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic70 _ _ _ _ fact575 fact582 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact587 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.arcConnectedSpace
theorem fact588 : CompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic24 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact589 : ¬(T2Space TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic139 _ _ _ fact389 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact590 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic1 _ _ fact589 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact591 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic1 _ _ fact590 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact592 : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic53 _ _ fact397 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact593 : ¬(CompletelyRegularSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic64 _ _ fact401 («conditional_rule.one-point-compactification-completely-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact594 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.stronglyConnectedSpace
theorem fact595 : PreconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic0 _ _ fact594 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact596 : CountablyCompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic7 _ _ fact588 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact597 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic7 _ _ fact596 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact598 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic0 _ _ fact597 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact599 : ¬(DiscreteTopology TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic64 _ _ fact388 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact600 : ¬(T25Space TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic139 _ _ _ fact389 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact601 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic1 _ _ fact600 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact602 : T1Space TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic15 _ _ fact393 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.HewittStarDoubledCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition603 : Nonempty TopologyByExample.OpcHewittStarDoubledCircle := by
  have h1009 : Nonempty TopologyByExample.OpcHewittStarDoubledCircle := inferInstance
  exact h1009
theorem fact604 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittStarDoubledCircle :=
  have _h1010 : Nonempty TopologyByExample.OpcHewittStarDoubledCircle := condition603
  propLogic0 _ _ fact602 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact605 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) := TopologyByExample.OpcHewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem fact606 : LocallyPathConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.locallyPathConnectedSpace
theorem fact607 : LocallyConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic0 _ _ fact606 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact608 : ¬(NormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic140 _ _ _ _ fact393 fact389 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact609 : ParacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic7 _ _ fact588 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact610 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic7 _ _ fact587 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact611 : ¬(PerfectlyNormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic64 _ _ fact412 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact612 : ¬(RegularSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic64 _ _ fact414 («conditional_rule.one-point-compactification-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact613 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic14 _ _ fact416 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact614 : T0Space TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic15 _ _ fact413 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact615 : ¬(TotallyDisconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic64 _ _ fact415 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact616 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic64 _ _ fact408 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact617 : ¬(TotallySeparatedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic64 _ _ fact417 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact618 : ¬(ZeroDimensionalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic64 _ _ fact418 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact619 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic71 _ _ _ fact202 fact235 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact620 : CompletelyNormalSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic29 _ _ fact224 («conditional_rule.open-extension-completely-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact621 : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic24 _ («conditional_rule.open-extension-connected» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact622 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic24 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact623 : NormalSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic24 _ («conditional_rule.open-extension-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact624 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic24 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact625 : ¬(T0Space (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) :=
  propLogic23 _ _ fact230 («conditional_rule.open-extension-t0» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact626 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition627 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := by
  have h1051 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  exact h1051
theorem fact628 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  have _h1052 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := condition627
  propLogic75 _ _ fact626 («conditional_rule.open-extension-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact629 : CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic24 _ («conditional_rule.open-extension-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition630 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := by
  have h1057 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  exact h1057
theorem fact631 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1058 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition630
  propLogic22 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact632 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact633 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1063 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h1062 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact632 h1063
    exact h1062
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact634 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1065 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h1064 : T2Space TopologyByExample.OpenLongRay := propLogic7 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact632 h1065
    exact h1064
theorem fact635 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact636 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic50 _ _ _ _ fact633 fact634 fact635 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
theorem fact637 : CompletelyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic15 _ _ fact636 («conditional_rule.open-extension-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact638 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1069 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition630
  propLogic22 _ («conditional_rule.open-extension-not-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact639 : PreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic24 _ («conditional_rule.open-extension-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact640 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic24 _ («conditional_rule.open-extension-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact641 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 _ _ fact640 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))))
theorem fact642 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1078 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition630
  propLogic22 _ («conditional_rule.open-extension-not-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact643 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1081 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition630
  propLogic22 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact644 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic24 _ («conditional_rule.open-extension-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact645 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact646 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 _ _ fact645 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact647 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic77 _ _ _ fact646 («conditional_rule.open-extension-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact648 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact649 : LocallyConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic15 _ _ fact648 («conditional_rule.open-extension-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact650 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic14 _ _ fact645 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact651 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1094 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition630
  propLogic22 _ («conditional_rule.open-extension-not-metrizable» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact652 : NormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic24 _ («conditional_rule.open-extension-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact653 : ParacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic24 _ («conditional_rule.open-extension-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact654 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic24 _ («conditional_rule.open-extension-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact655 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1103 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition630
  propLogic22 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact656 : ¬(RegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1106 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition630
  propLogic22 _ («conditional_rule.open-extension-not-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact657 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact658 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact659 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact658 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact660 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic33 _ _ _ fact657 fact659 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact661 : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic23 _ _ fact660 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)))
theorem fact662 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic14 _ _ fact661 («conditional_rule.open-extension-scattered» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact663 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic24 _ («conditional_rule.open-extension-strongly-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact664 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact634 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact665 : T0Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact664 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact666 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic29 _ _ fact665 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact667 : T0Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic15 _ _ fact666 («conditional_rule.open-extension-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact668 : ¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1127 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition630
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact669 : ¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1130 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition630
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact670 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1133 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition630
  propLogic22 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact671 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1136 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition630
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact672 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1139 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition630
  propLogic22 _ («conditional_rule.open-extension-not-totally-separated» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact673 : ¬(T25Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1142 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition630
  propLogic22 _ («conditional_rule.open-extension-not-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact674 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1145 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition630
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact675 : Countable ℚ := inferInstance
theorem fact676 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact677 : T2Space ℚ :=
  propLogic7 _ _ fact676 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact678 : T1Space ℚ :=
  propLogic0 _ _ fact677 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact679 : TopologyByExample.TotallyPathDisconnectedSpace ℚ :=
  propLogic44 _ _ _ fact675 fact678 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition680 : Nonempty ℚ := by
  have h1154 : Nonempty ℚ := inferInstance
  exact h1154
theorem fact681 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1155 : Nonempty ℚ := condition680
  propLogic45 _ _ fact679 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (ℚ)))
theorem fact682 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1158 : Nonempty ℚ := condition680
  propLogic22 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (ℚ)))
theorem fact683 : PerfectlyNormalSpace ℚ :=
  propLogic7 _ _ fact676 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℚ)))
theorem fact684 : CompletelyNormalSpace ℚ :=
  propLogic0 _ _ fact683 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℚ)))
theorem fact685 : CompletelyNormalSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic29 _ _ fact684 («conditional_rule.open-extension-completely-normal» (X := (ℚ)))
theorem fact686 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1167 : Nonempty ℚ := condition680
  propLogic22 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℚ)))
theorem fact687 : PreconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic24 _ («conditional_rule.open-extension-connected» (X := (ℚ)))
theorem fact688 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1172 : Nonempty ℚ := condition680
  propLogic22 _ («conditional_rule.open-extension-not-discrete» (X := (ℚ)))
theorem fact689 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1175 : Nonempty ℚ := condition680
  propLogic22 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (ℚ)))
theorem fact690 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic24 _ («conditional_rule.open-extension-has-closed-point» (X := (ℚ)))
theorem fact691 : ParacompactSpace ℚ :=
  propLogic7 _ _ fact676 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem fact692 : NormalSpace ℚ :=
  propLogic9 _ _ _ fact691 fact677 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem fact693 : RegularSpace ℚ :=
  propLogic7 _ _ fact676 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact694 : R0Space ℚ :=
  propLogic0 _ _ fact693 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (ℚ)))
theorem fact695 : CompletelyRegularSpace ℚ :=
  propLogic9 _ _ _ fact692 fact694 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (ℚ)))
theorem fact696 : ZeroDimensionalSpace ℚ :=
  propLogic12 _ _ _ fact675 fact695 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact697 : T0Space ℚ :=
  propLogic0 _ _ fact678 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact698 : TotallySeparatedSpace ℚ :=
  propLogic68 _ _ _ fact696 fact697 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℚ)))
theorem fact699 : TotallyDisconnectedSpace ℚ :=
  propLogic0 _ _ fact698 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℚ)))
theorem fact700 : TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic141 _ _ fact699 («conditional_rule.open-extension-dispersion-point» (X := (ℚ)))
theorem fact701 : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogic0 _ _ fact675 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem fact702 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact703 : ¬(DiscreteTopology ℚ) :=
  propLogic1 _ _ fact702 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact704 : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogic31 _ _ _ fact701 fact703 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem fact705 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic128 _ _ _ fact704 («conditional_rule.open-extension-locally-arc-connected» (X := (ℚ)))
theorem fact706 : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic5 _ _ _ fact677 fact704 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem fact707 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic2 _ _ _ fact696 fact706 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (ℚ)))
theorem fact708 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic23 _ _ fact707 («conditional_rule.open-extension-locally-connected» (X := (ℚ)))
theorem fact709 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic23 _ _ fact706 («conditional_rule.open-extension-locally-path-connected» (X := (ℚ)))
theorem fact710 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1216 : Nonempty ℚ := condition680
  propLogic22 _ («conditional_rule.open-extension-not-metrizable» (X := (ℚ)))
theorem fact711 : NormalSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic24 _ («conditional_rule.open-extension-normal» (X := (ℚ)))
theorem fact712 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic24 _ («conditional_rule.open-extension-path-connected» (X := (ℚ)))
theorem fact713 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1223 : Nonempty ℚ := condition680
  propLogic22 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (ℚ)))
theorem fact714 : ¬(RegularSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1226 : Nonempty ℚ := condition680
  propLogic22 _ («conditional_rule.open-extension-not-regular» (X := (ℚ)))
theorem fact715 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
theorem fact716 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact717 : ¬(TopologyByExample.ScatteredSpace ℚ) :=
  propLogic80 _ _ _ fact715 fact716 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℚ)) (h2 := h2))
theorem fact718 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic23 _ _ fact717 («conditional_rule.open-extension-scattered» (X := (ℚ)))
theorem fact719 : T0Space (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic29 _ _ fact697 («conditional_rule.open-extension-t0» (X := (ℚ)))
theorem fact720 : ¬(T1Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1235 : Nonempty ℚ := condition680
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
theorem fact721 : ¬(T2Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1238 : Nonempty ℚ := condition680
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
theorem fact722 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1241 : Nonempty ℚ := condition680
  propLogic22 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (ℚ)))
theorem fact723 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1244 : Nonempty ℚ := condition680
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (ℚ)))
theorem fact724 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1247 : Nonempty ℚ := condition680
  propLogic22 _ («conditional_rule.open-extension-not-totally-separated» (X := (ℚ)))
theorem fact725 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic24 _ («conditional_rule.open-extension-ultraconnected» (X := (ℚ)))
theorem fact726 : ¬(T25Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1252 : Nonempty ℚ := condition680
  propLogic22 _ («conditional_rule.open-extension-not-urysohn» (X := (ℚ)))
theorem fact727 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1255 : Nonempty ℚ := condition680
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℚ)))
theorem fact728 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact729 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact728 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact730 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact731 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact730 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact732 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact733 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact732 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact734 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic7 _ _ fact657 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact735 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic35 _ _ _ fact731 fact659 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact736 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic34 _ _ _ fact734 fact659 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact737 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ fact735 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact738 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic35 _ _ _ fact731 fact733 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact739 : TotallySeparatedSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instTotallySeparatedSpace
theorem fact740 : TotallyDisconnectedSpace TopologyByExample.Mysior :=
  propLogic0 _ _ fact739 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact741 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Mysior :=
  propLogic7 _ _ fact740 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact742 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic7 _ _ fact741 (fun _ ↦ «conditional_rule.pathless-cone-paths» (X := (TopologyByExample.Mysior)))
theorem fact743 : T2Space TopologyByExample.Mysior :=
  propLogic0 _ _ fact739 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Mysior)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition744 : Nonempty TopologyByExample.Mysior := by
  have h1285 : Nonempty TopologyByExample.Mysior := ⟨TopologyByExample.Mysior.infty⟩
  exact h1285
theorem fact745 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  have _h1286 : Nonempty TopologyByExample.Mysior := condition744
  propLogic45 _ _ fact743 («conditional_rule.pathless-cone-not-biconnected» (X := (TopologyByExample.Mysior)))
theorem fact746 : ¬(Subsingleton (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic6 _ _ fact745 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact747 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic25 _ _ _ fact742 fact746 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact748 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic1 _ _ fact747 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact749 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_weaklyLocallyCompactSpace
theorem fact750 : ¬(CompactSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact749 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact751 : ¬(CompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic14 _ _ fact750 («conditional_rule.pathless-cone-compact» (X := (TopologyByExample.Mysior)))
theorem fact752 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_countablyParacompactSpace
theorem fact753 : ¬(PerfectlyNormalSpace TopologyByExample.Mysior) :=
  propLogic6 _ _ fact752 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact754 : ¬(PerfectlyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic64 _ _ fact753 («conditional_rule.pathless-cone-perfectly-normal-reflection» (X := (TopologyByExample.Mysior)))
theorem fact755 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic1 _ _ fact754 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact756 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic1 _ _ fact755 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact757 : TopologyByExample.MetacompactSpace TopologyByExample.Mysior := TopologyByExample.Mysior.metacompactSpace
theorem fact758 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Mysior :=
  propLogic0 _ _ fact757 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Mysior)))
theorem fact759 : ¬(NormalSpace TopologyByExample.Mysior) :=
  propLogic31 _ _ _ fact758 fact752 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact760 : ¬(CompletelyNormalSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact759 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Mysior)))
theorem fact761 : ¬(CompletelyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic64 _ _ fact760 («conditional_rule.pathless-cone-completely-normal-reflection» (X := (TopologyByExample.Mysior)))
theorem fact762 : ¬(CompletelyRegularSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_completelyRegularSpace
theorem fact763 : ¬(CompletelyRegularSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic64 _ _ fact762 («conditional_rule.pathless-cone-completely-regular-reflection» (X := (TopologyByExample.Mysior)))
theorem fact764 : PreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic24 _ («conditional_rule.pathless-cone-connected» (X := (TopologyByExample.Mysior)))
theorem fact765 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic64 _ _ fact750 («conditional_rule.pathless-cone-weakly-locally-compact-reflection» (X := (TopologyByExample.Mysior)))
theorem fact766 : ¬(DiscreteTopology (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic1 _ _ fact765 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact767 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Mysior :=
  propLogic0 _ _ fact739 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Mysior)))
theorem fact768 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic131 _ _ fact767 («conditional_rule.pathless-cone-functionally-hausdorff» (X := (TopologyByExample.Mysior)))
theorem fact769 : TopologyByExample.HasClosedPoint (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic24 _ («conditional_rule.pathless-cone-has-closed-point» (X := (TopologyByExample.Mysior)))
theorem fact770 : ¬(DiscreteTopology TopologyByExample.Mysior) :=
  propLogic1 _ _ fact749 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact771 : ¬(LocallyConnectedSpace TopologyByExample.Mysior) :=
  propLogic11 _ _ _ fact740 fact770 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact772 : ¬(LocallyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic64 _ _ fact771 («conditional_rule.pathless-cone-locally-connected-reflection» (X := (TopologyByExample.Mysior)))
theorem fact773 : ¬(LocallyPathConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic6 _ _ fact772 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact774 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic1 _ _ fact773 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact775 : ¬(NormalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic64 _ _ fact752 («conditional_rule.pathless-cone-normal-reflection» (X := (TopologyByExample.Mysior)))
theorem fact776 : ¬(ParacompactSpace TopologyByExample.Mysior) :=
  propLogic6 _ _ fact752 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact777 : ¬(ParacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic14 _ _ fact776 («conditional_rule.pathless-cone-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact778 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_pseudocompactSpace
theorem fact779 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic64 _ _ fact778 («conditional_rule.pathless-cone-pseudocompact-reflection» (X := (TopologyByExample.Mysior)))
theorem fact780 : RegularSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instRegularSpace
theorem fact781 : RegularSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic131 _ _ fact780 («conditional_rule.pathless-cone-regular» (X := (TopologyByExample.Mysior)))
theorem fact782 : T1Space TopologyByExample.Mysior := TopologyByExample.Mysior.instT1Space
theorem fact783 : T1Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic131 _ _ fact782 («conditional_rule.pathless-cone-t1» (X := (TopologyByExample.Mysior)))
theorem fact784 : ¬(TotallyDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic35 _ _ _ fact764 fact766 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact785 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic27 _ _ _ fact783 fact784 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact786 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic6 _ _ fact779 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact787 : T0Space TopologyByExample.Mysior :=
  propLogic0 _ _ fact782 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Mysior)))
theorem fact788 : T0Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic131 _ _ fact787 («conditional_rule.pathless-cone-t0» (X := (TopologyByExample.Mysior)))
theorem fact789 : T2Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic7 _ _ fact743 (fun _ ↦ «conditional_rule.pathless-cone-t2» (X := (TopologyByExample.Mysior)))
theorem fact790 : ¬(TotallySeparatedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic6 _ _ fact784 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact791 : T25Space TopologyByExample.Mysior :=
  propLogic7 _ _ fact739 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Mysior)))
theorem fact792 : T25Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic131 _ _ fact791 («conditional_rule.pathless-cone-urysohn» (X := (TopologyByExample.Mysior)))
theorem fact793 : ¬(ZeroDimensionalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic6 _ _ fact763 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact794 : T2Space TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact795 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_countablyMetacompactSpace
theorem fact796 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic6 _ _ fact795 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact797 : ¬(SigmaCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic11 _ _ _ fact794 fact796 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact798 : ¬(CompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact797 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact799 : ¬(CompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic23 _ _ fact798 («conditional_rule.pathless-cone-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact800 : ¬(CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_completelyNormalSpace
theorem fact801 : ¬(PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic6 _ _ fact800 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact802 : ¬(PerfectlyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic53 _ _ fact801 («conditional_rule.pathless-cone-perfectly-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact803 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic1 _ _ fact802 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact804 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic1 _ _ fact803 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact805 : ¬(CompletelyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic53 _ _ fact800 («conditional_rule.pathless-cone-completely-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact806 : NormalSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact807 : T1Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact794 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact808 : R0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact807 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact809 : CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic9 _ _ _ fact806 fact808 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact810 : CompletelyRegularSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic0 _ _ fact809 (fun _ ↦ «conditional_rule.pathless-cone-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact811 : PreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic24 _ («conditional_rule.pathless-cone-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact812 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic53 _ _ fact795 («conditional_rule.pathless-cone-countably-metacompact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact813 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic64 _ _ fact798 («conditional_rule.pathless-cone-weakly-locally-compact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact814 : ¬(DiscreteTopology (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic1 _ _ fact813 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact815 : T0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact807 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact816 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic4 _ _ _ fact809 fact815 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact817 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic141 _ _ fact816 («conditional_rule.pathless-cone-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact818 : TopologyByExample.HasClosedPoint (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic24 _ («conditional_rule.pathless-cone-has-closed-point» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact819 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact820 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic0 _ _ fact819 (fun _ ↦ «conditional_rule.pathless-cone-paths» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact821 : ¬(LocallyPathConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic5 _ _ _ fact820 fact814 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact822 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic1 _ _ fact821 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact823 : LocallyConnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact824 : LocallyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic142 _ _ fact823 («conditional_rule.pathless-cone-locally-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact825 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic6 _ _ fact795 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact826 : ¬(NormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic64 _ _ fact825 («conditional_rule.pathless-cone-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact827 : ¬(ParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic6 _ _ fact825 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact828 : ¬(ParacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic23 _ _ fact827 («conditional_rule.pathless-cone-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact829 : ¬(CountablyCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact825 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact830 : ¬(∀ s : Set TopologyByExample.RudinBernsteinSpace, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic5 _ _ _ fact807 fact829 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.RudinBernsteinSpace)) (h2 := h2))
theorem fact831 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic33 _ _ _ fact806 fact830 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact832 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic53 _ _ fact831 («conditional_rule.pathless-cone-pseudocompact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact833 : RegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic7 _ _ fact809 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact834 : RegularSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic141 _ _ fact833 («conditional_rule.pathless-cone-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact835 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic6 _ _ fact832 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact836 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic143 _ _ _ _ fact811 fact824 fact835 (fun _ _ _ ↦ «conditional_rule.connected-locally-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact837 : T0Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic141 _ _ fact815 («conditional_rule.pathless-cone-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact838 : T1Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic141 _ _ fact807 («conditional_rule.pathless-cone-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact839 : T2Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic0 _ _ fact794 (fun _ ↦ «conditional_rule.pathless-cone-t2» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact840 : ¬(TotallyDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic35 _ _ _ fact811 fact814 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact841 : ¬(TotallySeparatedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic6 _ _ fact840 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact842 : T25Space TopologyByExample.RudinBernsteinSpace :=
  propLogic7 _ _ fact816 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact843 : T25Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic141 _ _ fact842 («conditional_rule.pathless-cone-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact844 : ¬(ZeroDimensionalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic35 _ _ _ fact824 fact802 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact845 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact846 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact847 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem fact848 : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogic6 _ _ fact847 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact849 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic27 _ _ _ fact846 fact848 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact850 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact851 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact852 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact853 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic6 _ _ fact852 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact854 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact853 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact855 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact854 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact856 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact857 : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic7 _ _ fact856 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact858 : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic31 _ _ _ fact857 fact853 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact859 : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact858 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact860 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact861 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic7 _ _ fact860 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact862 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact861 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact863 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic7 _ _ fact851 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact864 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic7 _ _ fact863 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact865 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact864 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact866 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact867 : ¬(DiscreteTopology TopologyByExample.PosetTwoZeros) :=
  propLogic58 _ _ _ fact851 fact866 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact868 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PosetTwoZeros) :=
  propLogic13 _ _ _ fact861 fact848 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact869 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic7 _ _ fact846 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition870 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1490 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1490
theorem fact871 : TopologyByExample.HasClosedPoint TopologyByExample.PosetTwoZeros :=
  have _h1491 : Nonempty TopologyByExample.PosetTwoZeros := condition870
  propLogic4 _ _ _ fact851 fact869 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact872 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PosetTwoZeros) :=
  propLogic6 _ _ fact847 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact873 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic6 _ _ fact850 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact874 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic11 _ _ _ fact846 fact867 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact875 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic7 _ _ fact860 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact876 : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic7 _ _ fact845 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact877 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact878 : ParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic7 _ _ fact851 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact879 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic44 _ _ _ fact877 fact861 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact880 : TopologyByExample.PathPreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact879 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact881 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic99 _ _ _ _ fact856 fact877 fact853 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact882 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic6 _ _ fact873 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact883 : ¬(TotallyDisconnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic33 _ _ _ fact875 fact867 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact884 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic34 _ _ _ fact876 fact867 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact885 : ¬(TotallySeparatedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic6 _ _ fact882 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact886 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogic6 _ _ fact882 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact887 : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic7 _ _ fact851 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact888 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic35 _ _ _ fact875 fact853 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact889 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact890 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact889 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact891 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact892 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact893 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic6 _ _ fact892 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact894 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic86 _ _ _ _ fact890 fact891 fact893 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact895 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic6 _ _ fact894 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact896 : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic144 _ _ fact895 fact895 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact897 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact898 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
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
    have h1536 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact897 h1537
    exact h1536
theorem fact899 : CompactSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic145 _ _ fact898 fact898 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact900 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic6 _ _ fact892 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact901 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic35 _ _ _ fact898 fact900 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact902 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact901 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition903 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h1546 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h1546
theorem fact904 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  have _h1547 : Nonempty TopologyByExample.LexicographicHilbertCube := condition903
  have _h1548 : Nonempty TopologyByExample.LexicographicHilbertCube := condition903
  propLogic146 _ _ fact902 («conditional_rule.product-completely-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact905 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic7 _ _ fact898 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact906 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact905 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact907 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic6 _ _ fact892 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact908 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic33 _ _ _ fact906 fact907 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact909 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
theorem fact910 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact901 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact911 : ¬(CompletelyNormalSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic147 _ _ _ _ _ fact908 fact890 fact909 fact910 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact912 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1567 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h1566 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic7 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact897 h1567
    exact h1566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact913 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1568 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h1565 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic7 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact912 h1568
    exact h1565
theorem fact914 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic7 _ _ fact898 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact915 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic9 _ _ _ fact913 fact914 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact916 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic9 _ _ _ fact915 fact914 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact917 : CompletelyRegularSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic145 _ _ fact916 fact916 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact918 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact919 : PreconnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic145 _ _ fact918 fact918 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact920 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic7 _ _ fact898 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact921 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic7 _ _ fact920 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact922 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact921 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact923 : TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic148 _ _ _ fact898 fact922 («conditional_rule.product-countably-metacompact-compact-factor» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact924 : ¬(DiscreteTopology ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  have _h1585 : Nonempty TopologyByExample.LexicographicHilbertCube := condition903
  propLogic53 _ _ fact910 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact925 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact890 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact926 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ _ fact916 fact925 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact927 : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic145 _ _ fact926 fact926 (fun _ _ ↦ «conditional_rule.product-functionally-hausdorff.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact928 : BaireSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic9 _ _ _ fact920 fact915 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact929 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic98 _ _ _ _ fact918 fact890 fact895 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact930 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic35 _ _ _ fact918 fact910 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact931 : ¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  have _h1600 : Nonempty TopologyByExample.LexicographicHilbertCube := condition903
  have _h1601 : Nonempty TopologyByExample.LexicographicHilbertCube := condition903
  propLogic149 _ _ _ _ _ _ _ fact928 fact890 fact929 fact930 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact932 : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic6 _ _ fact896 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))))
theorem fact933 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ _ fact889 fact910 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact934 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  have _h1609 : Nonempty TopologyByExample.LexicographicHilbertCube := condition903
  have _h1610 : Nonempty TopologyByExample.LexicographicHilbertCube := condition903
  propLogic146 _ _ fact933 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact935 : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic1 _ _ fact934 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))))
theorem fact936 : LocallyConnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic145 _ _ fact891 fact891 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact937 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  have _h1616 : Nonempty TopologyByExample.LexicographicHilbertCube := condition903
  have _h1617 : Nonempty TopologyByExample.LexicographicHilbertCube := condition903
  propLogic146 _ _ fact901 («conditional_rule.product-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact938 : T2Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic145 _ _ fact913 fact913 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact939 : NormalSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic4 _ _ _ fact899 fact938 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))))
theorem fact940 : ParacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic7 _ _ fact898 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact941 : ParacompactSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic112 _ _ _ fact898 fact940 («conditional_rule.product-compact-paracompact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact942 : ¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  have _h1628 : Nonempty TopologyByExample.LexicographicHilbertCube := condition903
  propLogic53 _ _ fact908 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact943 : RegularSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic145 _ _ fact915 fact915 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact944 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic6 _ _ fact892 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact945 : ¬(Countable TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact944 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact946 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic101 _ _ _ _ _ fact898 fact913 fact909 fact945 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact947 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  have _h1639 : Nonempty TopologyByExample.LexicographicHilbertCube := condition903
  have _h1640 : Nonempty TopologyByExample.LexicographicHilbertCube := condition903
  propLogic146 _ _ fact946 («conditional_rule.product-scattered» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact948 : T0Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic145 _ _ fact925 fact925 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact949 : T1Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic145 _ _ fact890 fact890 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact950 : ¬(TotallyDisconnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  have _h1647 : Nonempty TopologyByExample.LexicographicHilbertCube := condition903
  have _h1648 : Nonempty TopologyByExample.LexicographicHilbertCube := condition903
  propLogic146 _ _ fact930 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact951 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic145 _ _ fact889 fact889 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact952 : ¬(TotallySeparatedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic6 _ _ fact930 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact953 : ¬(TotallySeparatedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  have _h1655 : Nonempty TopologyByExample.LexicographicHilbertCube := condition903
  have _h1656 : Nonempty TopologyByExample.LexicographicHilbertCube := condition903
  propLogic146 _ _ fact952 («conditional_rule.product-totally-separated» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact954 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic12 _ _ _ fact925 fact915 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact955 : T25Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic145 _ _ fact954 fact954 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact956 : ¬(IndiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic6 _ _ fact893 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact957 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic35 _ _ _ fact918 fact956 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact958 : ¬(ZeroDimensionalSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  have _h1667 : Nonempty TopologyByExample.LexicographicHilbertCube := condition903
  have _h1668 : Nonempty TopologyByExample.LexicographicHilbertCube := condition903
  propLogic146 _ _ fact957 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact959 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1672 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1672
  have h1673 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1672
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1673
  have h1674 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1674
  have h1675 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1675
  have h1676 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1672
    let h_nonempty := h1673
    let h_no_bot := h1674
    let h_countable := h1675
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1672
    let h_nonempty := h1673
    let h_no_bot := h1674
    let h_countable := h1675
    let h_countable_coinitial := h1676
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact960 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact959 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact961 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact962 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact961 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact963 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic7 _ _ fact961 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact964 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact965 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h1688 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1688
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1688
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact966 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ _ fact964 fact965 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact967 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic35 _ _ _ fact963 fact966 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact968 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact967 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact969 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic7 _ _ fact961 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact970 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact969 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact971 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact970 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact972 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1699 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1699
  have h1700 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1699
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1700
  have h1701 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1701
  have h1702 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1702
  have h1703 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1699
    let h_nonempty := h1700
    let h_no_bot := h1701
    let h_countable := h1702
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1699
    let h_nonempty := h1700
    let h_no_bot := h1701
    let h_countable := h1702
    let h_countable_coinitial := h1703
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact973 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ fact972 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact974 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
theorem fact975 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic126 _ _ _ fact974 fact965 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
theorem fact976 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic27 _ _ _ fact975 fact965 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact977 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic7 _ _ fact961 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact978 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact977 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact979 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic7 _ _ fact962 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact980 : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ fact973 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact981 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ fact973 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact982 : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) :=
  have h1721 : WellFoundedGT ℕᵒᵈ := inferInstance
  let : WellFoundedGT ℕᵒᵈ := h1721
  (by
    let X := ℕᵒᵈ
    let h_reverse_well_ordered := h1721
    exact (TopologyByExample.RightOrderTopologies.scatteredSpace))
theorem fact983 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic7 _ _ fact963 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact984 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic35 _ _ _ fact978 fact981 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact985 : T0Space Prop := inferInstance
theorem fact986 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact987 : ¬(T2Space Prop) :=
  propLogic6 _ _ fact986 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact988 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop) :=
  propLogic13 _ _ _ fact985 fact987 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (Prop)))
theorem fact989 : Finite Prop := inferInstance
theorem fact990 : TopologyByExample.ScatteredSpace Prop :=
  propLogic4 _ _ _ fact989 fact985 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition991 : Nonempty Prop := by
  have h1734 : Nonempty Prop := inferInstance
  exact h1734
theorem fact992 : ¬(Subsingleton Prop) :=
  have _h1735 : Nonempty Prop := condition991
  propLogic6 _ _ fact988 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X := (Prop)))
theorem fact993 : ¬(TopologyByExample.ArcConnectedSpace Prop) :=
  propLogic27 _ _ _ fact990 fact992 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Prop)))
theorem fact994 : CompactSpace Prop :=
  propLogic0 _ _ fact989 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact995 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic1 _ _ fact987 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact996 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace Prop) :=
  propLogic1 _ _ fact995 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (Prop)))
theorem fact997 : CompletelyNormalSpace Prop := inferInstance
theorem fact998 : ¬(R0Space Prop) :=
  propLogic27 _ _ _ fact985 fact986 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact999 : ¬(RegularSpace Prop) :=
  propLogic6 _ _ fact998 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact1000 : ¬(CompletelyRegularSpace Prop) :=
  propLogic1 _ _ fact999 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact1001 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem fact1002 : PreconnectedSpace Prop :=
  propLogic0 _ _ fact1001 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem fact1003 : NormalSpace Prop :=
  propLogic7 _ _ fact997 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem fact1004 : TopologyByExample.HasDispersionPoint Prop := TopologyByExample.DispersionExamples.sierpinski_dispersion
theorem fact1005 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem fact1006 : LocallyConnectedSpace Prop :=
  propLogic0 _ _ fact1005 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem fact1007 : TopologyByExample.CountablyMetacompactSpace Prop :=
  propLogic150 _ _ _ _ _ fact985 fact1003 fact1004 fact1006 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-countably-metacompact» (X := (Prop)))
theorem fact1008 : ¬(DiscreteTopology Prop) :=
  propLogic1 _ _ fact995 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Prop)))
theorem fact1009 : ¬(T25Space Prop) :=
  propLogic6 _ _ fact987 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact1010 : ¬(TopologyByExample.FunctionallyHausdorffSpace Prop) :=
  propLogic1 _ _ fact1009 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Prop)))
theorem fact1011 : TopologyByExample.HasClosedPoint Prop :=
  have _h1765 : Nonempty Prop := condition991
  propLogic4 _ _ _ fact994 fact985 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Prop)))
theorem fact1012 : PreirreducibleSpace Prop := TopologyByExample.Sierpinski.preirreducibleSpace
theorem fact1013 : ¬(TopologyByExample.LocallyArcConnectedSpace Prop) :=
  propLogic11 _ _ _ fact990 fact1008 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Prop)))
theorem fact1014 : ParacompactSpace Prop :=
  propLogic7 _ _ fact994 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (Prop)))
theorem fact1015 : ¬(PerfectlyNormalSpace Prop) :=
  propLogic1 _ _ fact998 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem fact1016 : TopologyByExample.StronglyConnectedSpace Prop :=
  propLogic7 _ _ fact1012 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Prop)))
theorem fact1017 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogic6 _ _ fact986 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem fact1018 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Prop) :=
  propLogic6 _ _ fact986 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (Prop)))
theorem fact1019 : ¬(TotallySeparatedSpace Prop) :=
  propLogic6 _ _ fact987 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact1020 : TopologyByExample.UltraconnectedSpace Prop :=
  propLogic44 _ _ _ fact1003 fact1016 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (Prop)))
theorem fact1021 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic31 _ _ _ fact985 fact1019 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact1022 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1023 : ¬(CompactSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic105 _ _ _ fact1022 («conditional_rule.sum-compact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1024 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact1025 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact1026 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic27 _ _ _ fact1024 fact1025 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact1027 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic106 _ _ _ fact1026 («conditional_rule.sum-completely-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1028 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1029 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1797 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1796 : T2Space TopologyByExample.OmegaOne := propLogic7 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1028 h1797
    exact h1796
theorem fact1030 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1031 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic9 _ _ _ fact1029 fact1030 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1032 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic9 _ _ _ fact1031 fact1030 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1033 : CompletelyRegularSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic116 _ _ _ fact208 fact1032 («conditional_rule.sum-completely-regular» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1034 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact206 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact1035 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1034 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact1036 : TopologyByExample.CountablyMetacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1035 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology Bool ⊤)))
theorem fact1037 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1038 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1037 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact1039 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic7 _ _ fact1038 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact1040 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1039 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOne)))
theorem fact1041 : TopologyByExample.CountablyMetacompactSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic116 _ _ _ fact1036 fact1040 («conditional_rule.sum-countably-metacompact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1042 : ¬(DiscreteTopology ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic106 _ _ _ fact232 («conditional_rule.sum-discrete» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1043 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact1044 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact1043 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact1045 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic13 _ _ _ fact1044 fact225 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1046 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic106 _ _ _ fact1045 («conditional_rule.sum-functionally-hausdorff» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1047 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact206 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1048 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic13 _ _ _ fact1024 fact225 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1049 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic34 _ _ _ fact1047 fact1048 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact1050 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact1049 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1051 : ¬(TopologicalSpace.MetrizableSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic106 _ _ _ fact1050 («conditional_rule.sum-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1052 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact206 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact1053 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1052 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1054 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1842 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h1841 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact1028 h1842
    exact h1841
theorem fact1055 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic7 _ _ fact1054 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1056 : NormalSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic116 _ _ _ fact1053 fact1055 («conditional_rule.sum-normal» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1057 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic34 _ _ _ fact1038 fact1022 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1058 : ¬(ParacompactSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic105 _ _ _ fact1057 («conditional_rule.sum-paracompact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1059 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact1060 : ¬(PerfectlyNormalSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic105 _ _ _ fact1059 («conditional_rule.sum-perfectly-normal» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1061 : RegularSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic116 _ _ _ fact209 fact1031 («conditional_rule.sum-regular» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1062 : ¬(T0Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic106 _ _ _ fact226 («conditional_rule.sum-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1063 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic6 _ _ fact226 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact1064 : ¬(T1Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic106 _ _ _ fact1063 («conditional_rule.sum-t1» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1065 : ¬(T2Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic106 _ _ _ fact1049 («conditional_rule.sum-t2» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1066 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact1067 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic35 _ _ _ fact1066 fact232 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact1068 : ¬(TotallyDisconnectedSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic106 _ _ _ fact1067 («conditional_rule.sum-totally-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1069 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic106 _ _ _ fact233 («conditional_rule.sum-totally-path-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1070 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic6 _ _ fact1049 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1071 : ¬(TotallySeparatedSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic106 _ _ _ fact1070 («conditional_rule.sum-totally-separated» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1072 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic6 _ _ fact1049 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1073 : ¬(T25Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic106 _ _ _ fact1072 («conditional_rule.sum-urysohn» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1074 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1075 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1029 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1076 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic44 _ _ _ fact1074 fact1075 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1077 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic59 _ _ _ _ fact1029 fact1076 fact1030 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1078 : ZeroDimensionalSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic116 _ _ _ fact207 fact1077 («conditional_rule.sum-zero-dimensional» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1079 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact1080 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
theorem fact1081 : ¬(NormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic31 _ _ _ fact1079 fact1080 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1082 : ¬(CompletelyNormalSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic53 _ _ fact1081 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1083 : ¬(CompletelyNormalSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space))) :=
  propLogic83 _ _ _ fact1082 («conditional_rule.sum-completely-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1084 : T2Space TopologyByExample.MADPsiSpace := inferInstance
theorem fact1085 : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact1086 : CompletelyRegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic54 _ _ _ _ fact1084 fact1085 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1087 : ZeroDimensionalSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact1088 : CompletelyRegularSpace TopologyByExample.Balogh.Space :=
  propLogic0 _ _ fact1087 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Balogh.Space)))
theorem fact1089 : CompletelyRegularSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic82 _ _ _ fact1086 fact1088 («conditional_rule.sum-completely-regular» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1090 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Space) := TopologyByExample.Balogh.not_countablyMetacompactSpace
theorem fact1091 : ¬(TopologyByExample.CountablyMetacompactSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space))) :=
  propLogic81 _ _ _ fact1090 («conditional_rule.sum-countably-metacompact» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1092 : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact1093 : T0Space TopologyByExample.MADPsiSpace :=
  propLogic7 _ _ fact1092 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1094 : T0Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic29 _ _ fact1093 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1095 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic4 _ _ _ fact1086 fact1094 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact1096 : TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact1097 : T0Space TopologyByExample.Balogh.Space :=
  propLogic7 _ _ fact1096 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Balogh.Space)))
theorem fact1098 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Balogh.Space :=
  propLogic4 _ _ _ fact1088 fact1097 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Balogh.Space)))
theorem fact1099 : TopologyByExample.FunctionallyHausdorffSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic82 _ _ _ fact1095 fact1098 («conditional_rule.sum-functionally-hausdorff» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1100 : NormalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic54 _ _ _ _ fact1084 fact1085 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1101 : CompletelyNormalSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact1102 : NormalSpace TopologyByExample.Balogh.Space :=
  propLogic7 _ _ fact1101 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Space)))
theorem fact1103 : NormalSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic82 _ _ _ fact1100 fact1102 («conditional_rule.sum-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1104 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Space) :=
  propLogic6 _ _ fact1090 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact1105 : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Space) :=
  propLogic6 _ _ fact1104 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact1106 : ¬(PerfectlyNormalSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space))) :=
  propLogic81 _ _ _ fact1105 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1107 : RegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic54 _ _ _ _ fact1084 fact1085 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1108 : RegularSpace TopologyByExample.Balogh.Space :=
  propLogic7 _ _ fact1088 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Balogh.Space)))
theorem fact1109 : RegularSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic82 _ _ _ fact1107 fact1108 («conditional_rule.sum-regular» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1110 : TopologyByExample.ScatteredSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic29 _ _ fact1092 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1111 : TopologyByExample.ScatteredSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic82 _ _ _ fact1110 fact1096 («conditional_rule.sum-scattered» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1112 : T0Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic82 _ _ _ fact1094 fact1097 («conditional_rule.sum-t0» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1113 : T1Space TopologyByExample.MADPsiSpace :=
  propLogic0 _ _ fact1084 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1114 : T1Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic29 _ _ fact1113 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1115 : T2Space TopologyByExample.Balogh.Space := inferInstance
theorem fact1116 : T1Space TopologyByExample.Balogh.Space :=
  propLogic0 _ _ fact1115 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Space)))
theorem fact1117 : T1Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic82 _ _ _ fact1114 fact1116 («conditional_rule.sum-t1» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1118 : T2Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic66 _ _ _ fact1084 fact1085 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1119 : T2Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic82 _ _ _ fact1118 fact1115 («conditional_rule.sum-t2» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1120 : TotallyDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic44 _ _ _ fact1110 fact1114 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact1121 : TotallyDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogic44 _ _ _ fact1096 fact1116 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact1122 : TotallyDisconnectedSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic82 _ _ _ fact1120 fact1121 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1123 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic7 _ _ fact1120 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact1124 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogic7 _ _ fact1121 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact1125 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic82 _ _ _ fact1123 fact1124 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1126 : ZeroDimensionalSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact1127 : ZeroDimensionalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic67 _ _ _ fact1126 fact1085 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1128 : TotallySeparatedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic68 _ _ _ fact1127 fact1094 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact1129 : TotallySeparatedSpace TopologyByExample.Balogh.Space :=
  propLogic68 _ _ _ fact1087 fact1097 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Balogh.Space)))
theorem fact1130 : TotallySeparatedSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic82 _ _ _ fact1128 fact1129 («conditional_rule.sum-totally-separated» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1131 : T25Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic69 _ _ _ fact1084 fact1085 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1132 : T25Space TopologyByExample.Balogh.Space :=
  propLogic7 _ _ fact1129 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Balogh.Space)))
theorem fact1133 : T25Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic82 _ _ _ fact1131 fact1132 («conditional_rule.sum-urysohn» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1134 : TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic24 _ («conditional_rule.uniform-cone-arc-connected-unconditional» (X := (TopologyByExample.KirchSpace)))
theorem fact1135 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  have _h1976 : Nonempty TopologyByExample.KirchSpace := condition457
  propLogic22 _ («conditional_rule.uniform-cone-not-biconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact1136 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic64 _ _ fact475 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1137 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic24 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1138 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic0 _ _ fact1137 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1139 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic7 _ _ fact461 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1140 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic64 _ _ fact486 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1141 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic64 _ _ fact474 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1142 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  have _h1991 : Nonempty TopologyByExample.KirchSpace := condition457
  propLogic22 _ («conditional_rule.uniform-cone-not-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1143 : ¬(Subsingleton (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic6 _ _ fact1135 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1144 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic31 _ _ _ fact1137 fact1143 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1145 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact1146 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1147 : Nonempty TopologyByExample.WarsawCircle := by
  have h1999 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h1999
theorem fact1148 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h2000 : Nonempty TopologyByExample.WarsawCircle := condition1147
  propLogic6 _ _ fact1146 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem fact1149 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic58 _ _ _ fact1145 fact1148 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact1150 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact1151 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact1152 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic7 _ _ fact1151 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact1153 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic7 _ _ fact1152 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1154 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1153 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1155 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic7 _ _ fact1152 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1156 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic7 _ _ fact1150 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact1157 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic9 _ _ _ fact1155 fact1156 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1158 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact1159 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1158 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1160 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic7 _ _ fact1150 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact1161 : TopologyByExample.CountablyParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic7 _ _ fact1160 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact1162 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1161 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact1163 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact1164 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact1163 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1165 : TopologyByExample.SubmetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic7 _ _ fact1152 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact1166 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1165 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.WarsawCircle)))
theorem fact1167 : T2Space TopologyByExample.WarsawCircle :=
  propLogic7 _ _ fact1152 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact1168 : T1Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1167 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
theorem fact1169 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h2034 : Nonempty TopologyByExample.WarsawCircle := condition1147
  propLogic0 _ _ fact1168 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact1170 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact1149 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1171 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact1163 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1172 : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact1171 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1173 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact1171 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1174 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ _ fact1150 fact1167 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1175 : ParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic7 _ _ fact1150 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact1176 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic7 _ _ fact1145 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1177 : R0Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1155 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.WarsawCircle)))
theorem fact1178 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogic28 _ _ _ fact1145 fact1148 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact1179 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic31 _ _ _ fact1157 fact1172 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1180 : T0Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1168 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact1181 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic35 _ _ _ fact1159 fact1164 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1182 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic31 _ _ _ fact1176 fact1148 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact1183 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic34 _ _ _ fact1177 fact1172 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1184 : T25Space TopologyByExample.WarsawCircle :=
  propLogic7 _ _ fact1166 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.WarsawCircle)))
theorem fact1185 : T25Space TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.t25Space
theorem fact1186 : T2Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact1185 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1187 : T1Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact1186 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1188 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := by
  have h2072 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := inferInstance
  exact h2072
theorem fact1189 : TopologyByExample.HasClosedPoint TopologyByExample.KModifiedHewittCorkscrew.Space :=
  have _h2073 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := condition1188
  propLogic0 _ _ fact1187 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1190 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.stronglyConnectedSpace
theorem fact1191 : PreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact1190 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1192 : LocallyPathConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.locallyPathConnectedSpace
theorem fact1193 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic44 _ _ _ fact1191 fact1192 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1194 : TopologyByExample.ArcConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic32 _ _ _ fact1186 fact1193 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1195 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic92 _ _ _ _ _ fact375 fact1189 fact351 fact1194 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1196 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic92 _ _ _ _ _ fact375 fact1189 fact347 fact1191 («conditional_rule.wedge-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1197 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space))) :=
  propLogic135 _ _ _ _ _ fact375 fact1189 fact357 («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1198 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic24 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1199 : LocallyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact1192 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1200 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic94 _ _ _ _ _ fact375 fact1189 fact353 fact1199 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1201 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic94 _ _ _ _ _ fact375 fact1189 fact378 fact1193 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1202 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic94 _ _ _ _ _ fact375 fact1189 fact346 fact1190 («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1203 : T0Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact1187 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1204 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic94 _ _ _ _ _ fact375 fact1189 fact370 fact1203 («conditional_rule.wedge-t0» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1205 : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic94 _ _ _ _ _ fact375 fact1189 fact352 fact1187 («conditional_rule.wedge-t1» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1206 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic94 _ _ _ _ _ fact375 fact1189 fact348 fact1186 («conditional_rule.wedge-t2» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1207 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic29 _ _ fact664 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact1208 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  have _h2108 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition630
  propLogic0 _ _ fact1207 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1209 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact1210 : TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine :=
  propLogic32 _ _ _ fact123 fact1209 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact1211 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic51 _ _ _ _ _ fact1208 fact141 fact626 fact1210 («conditional_rule.wedge-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1212 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic46 _ _ _ _ _ fact1208 fact141 fact117 («conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1213 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2117 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h2116 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic0 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact122 h2117
    exact h2116
theorem fact1214 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic51 _ _ _ _ _ fact1208 fact141 fact636 fact1213 («conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1215 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic52 _ _ _ fact729 fact731 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1216 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1209 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact1217 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic51 _ _ _ _ _ fact1208 fact141 fact1215 fact1216 («conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1218 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic24 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1219 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ fact1218 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1220 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ fact1219 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1221 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact1220 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1222 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic7 _ _ fact133 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1223 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1222 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact1224 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic51 _ _ _ _ _ fact1208 fact141 fact1221 fact1223 («conditional_rule.wedge-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1225 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic24 _ («conditional_rule.wedge-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1226 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic7 _ _ fact147 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1227 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1226 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1228 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic47 _ _ _ _ _ fact1208 fact141 fact648 fact1227 («conditional_rule.wedge-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1229 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ _ _ fact1208 fact141 fact645 («conditional_rule.wedge-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1230 : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic54 _ _ _ _ fact634 fact635 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1231 : NormalSpace TopologyByExample.LongLine :=
  propLogic7 _ _ fact1213 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1232 : NormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic47 _ _ _ _ _ fact1208 fact141 fact1230 fact1231 («conditional_rule.wedge-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1233 : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic34 _ _ _ fact133 fact117 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact1234 : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic55 _ _ _ _ _ fact1208 fact141 fact1233 («conditional_rule.wedge-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1235 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ fact626 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1236 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic47 _ _ _ _ _ fact1208 fact141 fact1235 fact1209 («conditional_rule.wedge-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1237 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic53 _ _ fact732 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1238 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ _ _ fact1208 fact141 fact1237 («conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared03
