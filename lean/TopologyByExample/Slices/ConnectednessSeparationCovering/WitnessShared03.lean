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
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HewittBernsteinTPD
public import TopologyByExample.Spaces.HewittCondensedComb
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.HewittTelophase
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.KModifiedHewittCorkscrew
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.SierpinskiCircle
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SineCurves
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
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
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.DoubleJones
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
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteFactorArcs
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
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathlessCone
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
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
theorem fact0 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact1 : T2Space TopologyByExample.Appert :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact2 : T1Space TopologyByExample.Appert :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact3 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact4 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact5 : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogic50 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact6 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact7 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact8 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic138 _ _ _ _ fact7 fact2 fact4 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact9 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact10 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic6 _ _ _ fact7 fact2 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact11 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic13 _ _ _ fact10 fact4 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact12 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact13 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert) :=
  propLogic11 _ _ fact12 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact14 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Appert) :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Appert)))
theorem fact15 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact16 : NormalSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact17 : Countable TopologyByExample.Appert := inferInstance
theorem fact18 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact19 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact20 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic139 _ _ _ _ _ fact16 fact1 fact18 fact19 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact21 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact20 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact22 : ¬(PreconnectedSpace TopologyByExample.Appert) :=
  propLogic50 _ _ _ fact19 fact4 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact23 : TopologyByExample.MetacompactSpace TopologyByExample.Appert :=
  propLogic5 _ _ _ fact18 fact1 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Appert)))
theorem fact24 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Appert)))
theorem fact25 : PerfectlyNormalSpace TopologyByExample.Appert :=
  propLogic140 _ _ _ _ fact17 fact2 fact16 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact26 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact25 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem fact27 : ¬(Finite TopologyByExample.Appert) :=
  propLogic11 _ _ fact5 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Appert)))
theorem fact28 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Appert)))
theorem fact29 : LindelofSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.Appert)))
theorem fact30 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact31 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Appert) :=
  propLogic24 _ _ _ fact30 fact4 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact32 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic24 _ _ _ fact19 fact4 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact33 : ¬(LocallyPathConnectedSpace TopologyByExample.Appert) :=
  propLogic11 _ _ fact32 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact34 : ParacompactSpace TopologyByExample.Appert :=
  propLogic22 _ _ _ fact29 fact26 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.Appert)))
theorem fact35 : RegularSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact21 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact36 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Appert) :=
  propLogic11 _ _ fact22 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.Appert)))
theorem fact37 : T0Space TopologyByExample.Appert :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact38 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact19 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Appert)))
theorem fact39 : T25Space TopologyByExample.Appert :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Appert)))
theorem fact40 : T2Space TopologyByExample.Balogh.Arcs := inferInstance
theorem fact41 : PreconnectedSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact42 : LocallyPathConnectedSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact43 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic0 _ _ _ fact41 fact42 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact44 : TopologyByExample.ArcConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic1 _ _ _ fact40 fact43 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact45 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Arcs) := TopologyByExample.Balogh.not_countablyMetacompactArcs
theorem fact46 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic11 _ _ fact45 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact47 : ¬(SigmaCompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic24 _ _ _ fact40 fact46 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact48 : ¬(CompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact49 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic11 _ _ fact45 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact50 : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Arcs) :=
  propLogic11 _ _ fact49 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact51 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Balogh.Arcs) :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact52 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Balogh.Arcs) :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact53 : CompletelyNormalSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact54 : NormalSpace TopologyByExample.Balogh.Arcs :=
  propLogic4 _ _ fact53 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact55 : T1Space TopologyByExample.Balogh.Arcs :=
  propLogic3 _ _ fact40 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact56 : R0Space TopologyByExample.Balogh.Arcs :=
  propLogic3 _ _ fact55 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact57 : CompletelyRegularSpace TopologyByExample.Balogh.Arcs :=
  propLogic5 _ _ _ fact54 fact56 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact58 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Balogh.Arcs) :=
  propLogic11 _ _ fact49 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact59 : ¬(DiscreteTopology TopologyByExample.Balogh.Arcs) :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact60 : T0Space TopologyByExample.Balogh.Arcs :=
  propLogic3 _ _ fact55 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact61 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Balogh.Arcs :=
  propLogic6 _ _ _ fact57 fact60 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Balogh.Arcs)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition62 : Nonempty TopologyByExample.Balogh.Arcs := by
  have h106 : Nonempty TopologyByExample.Balogh.Arcs := inferInstance
  exact h106
theorem fact63 : TopologyByExample.HasClosedPoint TopologyByExample.Balogh.Arcs :=
  have _h107 : Nonempty TopologyByExample.Balogh.Arcs := condition62
  propLogic3 _ _ fact55 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact64 : ¬(IndiscreteTopology TopologyByExample.Balogh.Arcs) :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact65 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic1 _ _ _ fact40 fact42 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact66 : LocallyConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic3 _ _ fact42 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact67 : ¬(ParacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic11 _ _ fact49 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact68 : RegularSpace TopologyByExample.Balogh.Arcs :=
  propLogic4 _ _ fact57 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact69 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Arcs) :=
  propLogic7 _ _ _ fact65 fact59 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact70 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic21 _ _ _ fact57 fact64 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact71 : ¬(TotallyDisconnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic10 _ _ _ fact41 fact59 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact72 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic8 _ _ _ fact42 fact59 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact73 : ¬(TotallySeparatedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic11 _ _ fact71 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact74 : T25Space TopologyByExample.Balogh.Arcs :=
  propLogic4 _ _ fact61 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact75 : ¬(ZeroDimensionalSpace TopologyByExample.Balogh.Arcs) :=
  propLogic10 _ _ _ fact66 fact50 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact76 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact77 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
theorem fact78 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact79 : TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly :=
  propLogic141 _ _ _ _ fact76 fact77 fact78 (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.Butterfly)))
theorem fact80 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact81 : ¬(DiscreteTopology TopologyByExample.Butterfly) :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact82 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Butterfly) :=
  propLogic50 _ _ _ fact78 fact81 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact83 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact84 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact85 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact86 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Butterfly) :=
  propLogic50 _ _ _ fact84 fact85 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact87 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Butterfly) :=
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Butterfly)))
theorem fact88 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact89 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic25 _ _ _ fact76 fact88 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact90 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact91 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact92 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact91 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact93 : NormalSpace TopologyByExample.Butterfly :=
  propLogic25 _ _ _ fact76 fact92 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.Butterfly)))
theorem fact94 : R0Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact76 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact95 : CompletelyRegularSpace TopologyByExample.Butterfly :=
  propLogic5 _ _ _ fact93 fact94 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Butterfly)))
theorem fact96 : PreconnectedSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact77 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Butterfly)))
theorem fact97 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact98 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact97 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Butterfly)))
theorem fact99 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact100 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact99 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact101 : T25Space TopologyByExample.Butterfly :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact102 : T2Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact101 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact103 : T1Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact102 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Butterfly)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition104 : Nonempty TopologyByExample.Butterfly := by
  have h172 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h172
theorem fact105 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h173 : Nonempty TopologyByExample.Butterfly := condition104
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact106 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Butterfly) :=
  propLogic11 _ _ fact82 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.Butterfly)))
theorem fact107 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact108 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact78 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact109 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact108 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact110 : ParacompactSpace TopologyByExample.Butterfly :=
  propLogic25 _ _ _ fact76 fact92 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact111 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Butterfly) :=
  propLogic7 _ _ _ fact78 fact81 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact112 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic8 _ _ _ fact94 fact107 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact113 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic9 _ _ _ fact93 fact112 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.Butterfly)))
theorem fact114 : T0Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact115 : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic10 _ _ _ fact96 fact81 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact116 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic8 _ _ _ fact108 fact81 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact117 : ¬(TotallySeparatedSpace TopologyByExample.Butterfly) :=
  propLogic11 _ _ fact115 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact118 : ¬(ZeroDimensionalSpace TopologyByExample.Butterfly) :=
  propLogic10 _ _ _ fact96 fact107 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact119 : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.hasDispersionPoint
theorem fact120 : TopologyByExample.BiconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact121 : ¬(CompactSpace TopologyByExample.DispersionCantorChain) := TopologyByExample.DispersionCantorChain.not_compactSpace
theorem fact122 : ¬(Finite TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ fact121 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact123 : ¬(Subsingleton TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ fact122 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact124 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic20 _ _ _ fact120 fact123 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact125 : ParacompactSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.paracompactSpace
theorem fact126 : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.stronglyConnectedSpace
theorem fact127 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic8 _ _ _ fact119 fact121 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact128 : ¬(NormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic14 _ _ _ fact126 fact127 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact129 : ¬(T2Space TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ _ fact125 fact128 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact130 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogic2 _ _ fact129 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact131 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogic2 _ _ fact130 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact132 : ¬(CompletelyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact133 : TopologyByExample.PseudocompactSpace TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact126 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact134 : TopologyByExample.CountablyParacompactSpace TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact125 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact135 : ¬(CountablyCompactSpace TopologyByExample.DispersionCantorChain) :=
  propLogic13 _ _ _ fact125 fact121 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact136 : ¬(CompletelyRegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogic87 _ _ _ _ fact133 fact134 fact135 (fun _ _ _ ↦ «conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact137 : PreconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact126 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact138 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DispersionCantorChain) :=
  propLogic142 _ _ _ _ fact125 fact119 fact121 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact139 : ¬(DiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact140 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DispersionCantorChain) :=
  propLogic20 _ _ _ fact126 fact123 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact141 : T1Space TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition142 : Nonempty TopologyByExample.DispersionCantorChain := by
  have h238 : Nonempty TopologyByExample.DispersionCantorChain := inferInstance
  exact h238
theorem fact143 : TopologyByExample.HasClosedPoint TopologyByExample.DispersionCantorChain :=
  have _h239 : Nonempty TopologyByExample.DispersionCantorChain := condition142
  propLogic3 _ _ fact141 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact144 : ¬(PreirreducibleSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ _ fact134 fact135 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact145 : ¬(IndiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ fact121 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact146 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic10 _ _ _ fact120 fact139 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact147 : ¬(LocallyConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic143 _ _ _ _ fact141 fact120 fact144 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact148 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic22 _ _ _ fact141 fact119 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact149 : ¬(LocallyPathConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic13 _ _ _ fact148 fact139 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact150 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic37 _ _ _ _ fact119 fact144 fact127 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)) (h3 := h3))
theorem fact151 : ¬(PerfectlyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ fact132 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact152 : ¬(RegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ _ fact125 fact128 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact153 : T0Space TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact141 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact154 : ¬(TotallyDisconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic10 _ _ _ fact137 fact139 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact155 : ¬(TotallySeparatedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ fact129 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact156 : ¬(T25Space TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ fact129 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact157 : ¬(ZeroDimensionalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic10 _ _ _ fact137 fact145 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact158 : TopologyByExample.ArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.arcConnectedSpace_real_prod_indiscrete
theorem fact159 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition160 : Nonempty ℝ := by
  have h270 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition161 : Nonempty (WithTopology Bool ⊤) := by
  have h273 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h273
  have h272 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h273
    exact (inferInstance))
  exact h272
theorem fact162 : ¬(CompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h271 : Nonempty ℝ := condition160
  have _h274 : Nonempty (WithTopology Bool ⊤) := condition161
  propLogic128 _ _ _ fact159 («conditional_rule.product-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact163 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact164 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact165 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h282 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h282
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h282
    exact (not_subsingleton X))
theorem fact166 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact164 fact165 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact167 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact168 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic14 _ _ _ fact163 fact167 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact169 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h286 : Nonempty ℝ := condition160
  have _h287 : Nonempty (WithTopology Bool ⊤) := condition161
  propLogic58 _ _ _ fact168 («conditional_rule.product-completely-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact170 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact171 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h291 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h290 : CompletelyNormalSpace ℝ := propLogic3 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact170 h291
    exact h290
theorem fact172 : CompletelyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h292 : Nonempty (WithTopology Bool ⊤) := condition161
  propLogic29 _ _ _ fact164 fact171 («conditional_rule.product-indiscrete-completely-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact173 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact174 : CompletelyRegularSpace ℝ :=
  propLogic3 _ _ fact173 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact175 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact176 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact175 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact177 : CompletelyRegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic22 _ _ _ fact174 fact176 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact178 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact179 : PreconnectedSpace ℝ :=
  propLogic3 _ _ fact178 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact180 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact164 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact181 : PreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic22 _ _ _ fact179 fact180 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact182 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact183 : SigmaCompactSpace ℝ :=
  propLogic3 _ _ fact182 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact184 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact185 : T2Space ℝ :=
  propLogic4 _ _ fact184 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact186 : TopologyByExample.MetacompactSpace ℝ :=
  propLogic5 _ _ _ fact183 fact185 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℝ)))
theorem fact187 : TopologyByExample.CountablyMetacompactSpace ℝ :=
  propLogic3 _ _ fact186 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℝ)))
theorem fact188 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact189 : TopologyByExample.CountablyMetacompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic129 _ _ _ _ _ fact187 fact188 («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact190 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact191 : ¬(Subsingleton ℝ) :=
  have _h322 : Nonempty ℝ := condition160
  propLogic11 _ _ fact190 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact192 : ¬(DiscreteTopology ℝ) :=
  propLogic65 _ _ _ fact179 fact191 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact193 : ¬(DiscreteTopology (ℝ × WithTopology Bool ⊤)) :=
  have _h325 : Nonempty (WithTopology Bool ⊤) := condition161
  propLogic45 _ _ fact192 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact194 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact164 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact195 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact196 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic20 _ _ _ fact195 fact165 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact197 : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h334 : Nonempty ℝ := condition160
  have _h335 : Nonempty (WithTopology Bool ⊤) := condition161
  propLogic58 _ _ _ fact196 («conditional_rule.product-functionally-hausdorff» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact198 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact199 : BaireSpace ℝ :=
  propLogic3 _ _ fact198 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact200 : T1Space ℝ :=
  propLogic3 _ _ fact185 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact201 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact202 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic4 _ _ fact201 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact203 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic4 _ _ fact202 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact204 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic13 _ _ _ fact203 fact192 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact205 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic14 _ _ _ fact164 fact165 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact206 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact180 fact205 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact207 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × WithTopology Bool ⊤)) :=
  have _h352 : Nonempty ℝ := condition160
  have _h353 : Nonempty (WithTopology Bool ⊤) := condition161
  propLogic144 _ _ _ _ _ _ _ _ _ _ _ _ _ fact199 fact200 fact204 fact206 («conditional_rule.product-cds-polish-clauses» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact208 : TopologyByExample.LocallyArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.locallyArcConnectedSpace_real_prod_indiscrete
theorem fact209 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact210 : LocallyConnectedSpace ℝ :=
  propLogic3 _ _ fact209 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact211 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact212 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact211 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact213 : LocallyConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic22 _ _ _ fact210 fact212 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact214 : LocallyPathConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic4 _ _ fact208 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact215 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact216 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic20 _ _ _ fact163 fact165 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact217 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact215 fact216 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact218 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic2 _ _ fact217 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact219 : ¬(TopologicalSpace.MetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h374 : Nonempty ℝ := condition160
  have _h375 : Nonempty (WithTopology Bool ⊤) := condition161
  propLogic58 _ _ _ fact218 («conditional_rule.product-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact220 : NormalSpace ℝ :=
  propLogic4 _ _ fact171 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℝ)))
theorem fact221 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic4 _ _ fact198 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact222 : PerfectlyNormalSpace ℝ :=
  propLogic4 _ _ fact221 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ)))
theorem fact223 : TopologyByExample.CountablyParacompactSpace ℝ :=
  propLogic3 _ _ fact222 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℝ)))
theorem fact224 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact176 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact225 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact226 : NormalSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic145 _ _ _ _ _ _ _ _ _ _ _ fact220 fact223 fact188 fact224 fact225 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact227 : ParacompactSpace ℝ :=
  propLogic4 _ _ fact221 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℝ)))
theorem fact228 : ParacompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic116 _ _ _ fact227 fact188 («conditional_rule.product-paracompact-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact229 : TopologyByExample.PathPreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic4 _ _ fact158 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact230 : PerfectlyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h397 : Nonempty (WithTopology Bool ⊤) := condition161
  propLogic27 _ _ _ fact164 fact222 («conditional_rule.product-indiscrete-perfectly-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact231 : RegularSpace ℝ :=
  propLogic4 _ _ fact174 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact232 : RegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic22 _ _ _ fact231 fact224 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact233 : ¬(TopologyByExample.ScatteredSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h404 : Nonempty ℝ := condition160
  have _h405 : Nonempty (WithTopology Bool ⊤) := condition161
  propLogic58 _ _ _ fact167 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact234 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact235 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact234 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact236 : SecondCountableTopology (ℝ × WithTopology Bool ⊤) :=
  propLogic22 _ _ _ fact235 fact225 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact237 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic13 _ _ _ fact173 fact159 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact238 : ¬(TopologyByExample.StronglyConnectedSpace ℝ) :=
  propLogic11 _ _ fact237 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (ℝ)))
theorem fact239 : ¬(TopologyByExample.StronglyConnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h416 : Nonempty ℝ := condition160
  have _h417 : Nonempty (WithTopology Bool ⊤) := condition161
  propLogic128 _ _ _ fact238 («conditional_rule.product-strongly-connected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact240 : ¬(Subsingleton (ℝ × WithTopology Bool ⊤)) :=
  propLogic11 _ _ fact193 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact241 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h422 : Nonempty ℝ := condition160
  have _h423 : Nonempty (WithTopology Bool ⊤) := condition161
  propLogic58 _ _ _ fact166 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact242 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic11 _ _ fact166 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact243 : ¬(T1Space (ℝ × WithTopology Bool ⊤)) :=
  have _h428 : Nonempty ℝ := condition160
  have _h429 : Nonempty (WithTopology Bool ⊤) := condition161
  propLogic58 _ _ _ fact242 («conditional_rule.product-t1» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact244 : ¬(T2Space (ℝ × WithTopology Bool ⊤)) :=
  have _h432 : Nonempty ℝ := condition160
  have _h433 : Nonempty (WithTopology Bool ⊤) := condition161
  propLogic58 _ _ _ fact217 («conditional_rule.product-t2» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact245 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h436 : Nonempty ℝ := condition160
  have _h437 : Nonempty (WithTopology Bool ⊤) := condition161
  propLogic58 _ _ _ fact206 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact246 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact211 fact205 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact247 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h442 : Nonempty ℝ := condition160
  have _h443 : Nonempty (WithTopology Bool ⊤) := condition161
  propLogic58 _ _ _ fact246 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact248 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic11 _ _ fact217 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact249 : ¬(TotallySeparatedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h448 : Nonempty ℝ := condition160
  have _h449 : Nonempty (WithTopology Bool ⊤) := condition161
  propLogic58 _ _ _ fact248 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact250 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic11 _ _ fact217 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact251 : ¬(T25Space (ℝ × WithTopology Bool ⊤)) :=
  have _h454 : Nonempty ℝ := condition160
  have _h455 : Nonempty (WithTopology Bool ⊤) := condition161
  propLogic58 _ _ _ fact250 («conditional_rule.product-urysohn» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact252 : ¬(IndiscreteTopology ℝ) :=
  propLogic11 _ _ fact159 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact253 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic10 _ _ _ fact179 fact252 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact254 : ¬(ZeroDimensionalSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h462 : Nonempty ℝ := condition160
  have _h463 : Nonempty (WithTopology Bool ⊤) := condition161
  propLogic128 _ _ _ fact253 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact255 : Cardinal.mk TopologyByExample.ErdosNormExtension = Cardinal.continuum := TopologyByExample.ErdosNormExtension.cardinalityContinuum
theorem fact256 : ¬(Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum) :=
  propLogic23 _ _ fact255 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.ErdosNormExtension)) (h1 := h1))
theorem fact257 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem fact258 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact257 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact259 : PerfectlyNormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact258 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact260 : CompletelyNormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic3 _ _ fact259 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact261 : ParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact258 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact262 : T2Space TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact258 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact263 : NormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic5 _ _ _ fact261 fact262 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact264 : TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem fact265 : T1Space TopologyByExample.ErdosNormExtension :=
  propLogic3 _ _ fact264 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact266 : R0Space TopologyByExample.ErdosNormExtension :=
  propLogic3 _ _ fact265 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact267 : CompletelyRegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic5 _ _ _ fact263 fact266 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact268 : ¬(Countable TopologyByExample.ErdosNormExtension) :=
  propLogic11 _ _ fact256 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact269 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic3 _ _ fact259 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact270 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic3 _ _ fact269 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact271 : TopologyByExample.SubmetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact258 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact272 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosNormExtension :=
  propLogic3 _ _ fact271 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact273 : RegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact258 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact274 : SecondCountableTopology TopologyByExample.ErdosNormExtension := inferInstance
theorem fact275 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ErdosNormExtension) :=
  propLogic13 _ _ _ fact274 fact268 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact276 : T0Space TopologyByExample.ErdosNormExtension :=
  propLogic3 _ _ fact265 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact277 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact264 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact278 : ¬(TotallySeparatedSpace TopologyByExample.ErdosNormExtension) := TopologyByExample.ErdosNormExtension.not_totallySeparatedSpace
theorem fact279 : T25Space TopologyByExample.ErdosNormExtension :=
  propLogic22 _ _ _ fact276 fact273 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact280 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) :=
  propLogic21 _ _ _ fact276 fact278 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact281 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.totallyPathDisconnectedSpace
theorem fact282 : ¬(Subsingleton TopologyByExample.HewittBernsteinTPD.Space) := TopologyByExample.HewittBernsteinTPD.not_subsingleton
theorem fact283 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic12 _ _ _ fact281 fact282 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact284 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic2 _ _ fact283 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact285 : RegularSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.regularSpace
theorem fact286 : T1Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic3 _ _ fact281 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact287 : T0Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic3 _ _ fact286 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact288 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.stronglyConnectedSpace
theorem fact289 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic20 _ _ _ fact288 fact282 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact290 : ¬(CompletelyRegularSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic50 _ _ _ fact287 fact289 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact291 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic7 _ _ _ fact285 fact290 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact292 : ¬(CompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic2 _ _ fact291 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact293 : LocallyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.locallyConnectedSpace
theorem fact294 : PreconnectedSpace TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic3 _ _ fact288 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact295 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic9 _ _ _ fact294 fact283 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact296 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic14 _ _ _ fact293 fact295 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact297 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic11 _ _ fact283 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact298 : ¬(NormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic14 _ _ _ fact288 fact297 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact299 : ¬(CompletelyNormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic2 _ _ fact298 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact300 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.countablyMetacompactSpace
theorem fact301 : ¬(DiscreteTopology TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic65 _ _ _ fact294 fact282 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition302 : Nonempty TopologyByExample.HewittBernsteinTPD.Space := by
  have h538 : Nonempty TopologyByExample.HewittBernsteinTPD.Space := inferInstance
  exact h538
theorem fact303 : TopologyByExample.HasClosedPoint TopologyByExample.HewittBernsteinTPD.Space :=
  have _h539 : Nonempty TopologyByExample.HewittBernsteinTPD.Space := condition302
  propLogic3 _ _ fact286 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact304 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic14 _ _ _ fact293 fact283 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact305 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic2 _ _ fact295 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact306 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic11 _ _ fact289 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact307 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic2 _ _ fact306 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact308 : ¬(ParacompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic24 _ _ _ fact285 fact298 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact309 : ¬(PerfectlyNormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic11 _ _ fact299 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact310 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic10 _ _ _ fact294 fact282 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact311 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic14 _ _ _ fact286 fact310 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact312 : T25Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic22 _ _ _ fact287 fact285 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact313 : T2Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic3 _ _ fact312 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact314 : ¬(TotallySeparatedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic11 _ _ fact289 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact315 : ¬(ZeroDimensionalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic21 _ _ _ fact287 fact314 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact316 : T2Space TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.t2Space
theorem fact317 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.pathPreconnectedSpace
theorem fact318 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogic1 _ _ _ fact316 fact317 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact319 : RegularSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.regularSpace
theorem fact320 : T1Space TopologyByExample.HewittCondensedComb :=
  propLogic3 _ _ fact316 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact321 : T0Space TopologyByExample.HewittCondensedComb :=
  propLogic3 _ _ fact320 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact322 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.stronglyConnectedSpace
theorem fact323 : ¬(Subsingleton TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_subsingleton
theorem fact324 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedComb) :=
  propLogic20 _ _ _ fact322 fact323 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact325 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedComb) :=
  propLogic50 _ _ _ fact321 fact324 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact326 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ _ fact319 fact325 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact327 : ¬(CompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic2 _ _ fact326 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact328 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic11 _ _ fact324 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact329 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic2 _ _ fact328 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact330 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic2 _ _ fact329 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact331 : R0Space TopologyByExample.HewittCondensedComb :=
  propLogic3 _ _ fact319 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact332 : ¬(LocallyConnectedSpace TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_locallyConnectedSpace
theorem fact333 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic11 _ _ fact332 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact334 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedComb) :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact335 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic8 _ _ _ fact331 fact334 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact336 : ¬(NormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic14 _ _ _ fact322 fact335 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact337 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic2 _ _ fact336 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact338 : PreconnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogic3 _ _ fact317 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact339 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.countablyMetacompactSpace
theorem fact340 : ¬(DiscreteTopology TopologyByExample.HewittCondensedComb) :=
  propLogic2 _ _ fact332 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition341 : Nonempty TopologyByExample.HewittCondensedComb := by
  have h602 : Nonempty TopologyByExample.HewittCondensedComb := inferInstance
  exact h602
theorem fact342 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedComb :=
  have _h603 : Nonempty TopologyByExample.HewittCondensedComb := condition341
  propLogic3 _ _ fact320 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact343 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic21 _ _ _ fact317 fact323 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact344 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedComb) :=
  propLogic20 _ _ _ fact320 fact343 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact345 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact346 : ¬(ParacompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic24 _ _ _ fact316 fact336 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact347 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic11 _ _ fact337 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact348 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedComb) :=
  propLogic9 _ _ _ fact318 fact323 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact349 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic2 _ _ fact343 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact350 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic11 _ _ fact324 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact351 : T25Space TopologyByExample.HewittCondensedComb :=
  propLogic22 _ _ _ fact321 fact319 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact352 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic21 _ _ _ fact321 fact350 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact353 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTelophase) := TopologyByExample.HewittTelophase.not_arcConnectedSpace
theorem fact354 : ¬(ParacompactSpace TopologyByExample.HewittTelophase) := TopologyByExample.CompactParacompactProfiles.hewittTelophase_not_paracompactSpace
theorem fact355 : ¬(CompactSpace TopologyByExample.HewittTelophase) :=
  propLogic2 _ _ fact354 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittTelophase)))
theorem fact356 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTelophase) :=
  propLogic2 _ _ fact354 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.HewittTelophase)))
theorem fact357 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTelophase) :=
  propLogic2 _ _ fact356 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittTelophase)))
theorem fact358 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.stronglyConnectedSpace
theorem fact359 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.locallyArcConnectedSpace
theorem fact360 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic8 _ _ _ fact359 fact353 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact361 : ¬(NormalSpace TopologyByExample.HewittTelophase) :=
  propLogic14 _ _ _ fact358 fact360 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTelophase)))
theorem fact362 : ¬(CompletelyNormalSpace TopologyByExample.HewittTelophase) :=
  propLogic2 _ _ fact361 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTelophase)))
theorem fact363 : ¬(IndiscreteTopology TopologyByExample.HewittTelophase) :=
  propLogic24 _ _ _ fact359 fact353 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact364 : ¬(CompletelyRegularSpace TopologyByExample.HewittTelophase) :=
  propLogic12 _ _ _ fact358 fact363 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact365 : PreconnectedSpace TopologyByExample.HewittTelophase :=
  propLogic3 _ _ fact358 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact366 : ¬(DiscreteTopology TopologyByExample.HewittTelophase) :=
  propLogic2 _ _ fact356 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HewittTelophase)))
theorem fact367 : ¬(Subsingleton TopologyByExample.HewittTelophase) :=
  propLogic11 _ _ fact353 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact368 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTelophase) :=
  propLogic20 _ _ _ fact358 fact367 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTelophase)))
theorem fact369 : T1Space TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition370 : Nonempty TopologyByExample.HewittTelophase := by
  have h650 : Nonempty TopologyByExample.HewittTelophase := inferInstance
  exact h650
theorem fact371 : TopologyByExample.HasClosedPoint TopologyByExample.HewittTelophase :=
  have _h651 : Nonempty TopologyByExample.HewittTelophase := condition370
  propLogic3 _ _ fact369 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTelophase)))
theorem fact372 : LocallyPathConnectedSpace TopologyByExample.HewittTelophase :=
  propLogic4 _ _ fact359 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact373 : LocallyConnectedSpace TopologyByExample.HewittTelophase :=
  propLogic3 _ _ fact372 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact374 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTelophase :=
  propLogic0 _ _ _ fact365 fact372 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact375 : ¬(PerfectlyNormalSpace TopologyByExample.HewittTelophase) :=
  propLogic11 _ _ fact362 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittTelophase)))
theorem fact376 : ¬(RegularSpace TopologyByExample.HewittTelophase) :=
  propLogic146 _ _ _ _ fact374 fact359 fact353 (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact377 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic10 _ _ _ fact365 fact367 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTelophase)))
theorem fact378 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTelophase) :=
  propLogic14 _ _ _ fact369 fact377 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTelophase)))
theorem fact379 : T0Space TopologyByExample.HewittTelophase :=
  propLogic3 _ _ fact369 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTelophase)))
theorem fact380 : ¬(T2Space TopologyByExample.HewittTelophase) :=
  propLogic147 _ _ _ _ fact365 fact359 fact353 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact381 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic8 _ _ _ fact372 fact366 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact382 : ¬(TotallySeparatedSpace TopologyByExample.HewittTelophase) :=
  propLogic11 _ _ fact380 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittTelophase)))
theorem fact383 : ¬(T25Space TopologyByExample.HewittTelophase) :=
  propLogic11 _ _ fact380 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittTelophase)))
theorem fact384 : ¬(ZeroDimensionalSpace TopologyByExample.HewittTelophase) :=
  propLogic10 _ _ _ fact365 fact363 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact385 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact386 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h684 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h683 : T2Space TopologyByExample.LongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact385 h684
    exact h683
theorem fact387 : T1Space TopologyByExample.LongRay :=
  propLogic3 _ _ fact386 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition388 : Nonempty TopologyByExample.LongRay := by
  have h686 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h686
theorem fact389 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h687 : Nonempty TopologyByExample.LongRay := condition388
  propLogic3 _ _ fact387 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact390 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  propLogic46 _ _ fact389 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact391 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact392 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic2 _ _ fact391 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact393 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic26 _ _ _ fact390 fact392 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact394 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic17 _ _ fact390 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact395 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h698 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h697 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact385 h698
    exact h697
theorem fact396 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact397 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic42 _ _ _ _ fact395 fact386 fact396 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact398 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic29 _ _ _ fact390 fact397 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact399 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic43 _ _ _ _ fact386 fact396 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact400 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic29 _ _ _ fact390 fact399 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact401 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact402 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact403 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact402 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact404 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic44 _ _ _ fact401 fact403 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
theorem fact405 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic29 _ _ _ fact390 fact404 («conditional_rule.indiscrete-loop-blowup-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact406 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic30 _ _ fact390 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact407 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic11 _ _ fact406 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact408 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic11 _ _ fact407 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact409 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic11 _ _ fact408 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact410 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact411 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic18 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact412 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic11 _ _ fact394 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact413 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic30 _ _ fact390 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact414 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic9 _ _ _ fact404 fact391 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact415 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic28 _ _ _ fact390 fact414 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact416 : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic43 _ _ _ _ fact386 fact396 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem fact417 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic27 _ _ _ fact390 fact416 («conditional_rule.indiscrete-loop-blowup-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact418 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic28 _ _ _ fact390 fact391 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact419 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic43 _ _ _ _ fact386 fact396 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact420 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic27 _ _ _ fact390 fact419 («conditional_rule.indiscrete-loop-blowup-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact421 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact422 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h746 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h745 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact421 h746
    exact h745
theorem fact423 : T1Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact422 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition424 : Nonempty TopologyByExample.OpenLongRay := by
  have h748 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h748
theorem fact425 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h749 : Nonempty TopologyByExample.OpenLongRay := condition424
  propLogic3 _ _ fact423 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact426 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic46 _ _ fact425 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact427 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem fact428 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic29 _ _ _ fact426 fact427 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact429 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic17 _ _ fact426 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact430 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic18 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact431 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic29 _ _ _ fact426 fact430 («conditional_rule.indiscrete-loop-blowup-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact432 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact433 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic27 _ _ _ fact426 fact432 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact434 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact435 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic28 _ _ _ fact426 fact434 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact436 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic14 _ _ _ fact433 fact435 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact437 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h768 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h767 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact421 h768
    exact h767
theorem fact438 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact439 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic42 _ _ _ _ fact437 fact422 fact438 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
theorem fact440 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic29 _ _ _ fact426 fact439 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact441 : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic43 _ _ _ _ fact422 fact438 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact442 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic29 _ _ _ fact426 fact441 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact443 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact444 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact443 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact445 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact446 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact445 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact447 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic44 _ _ _ fact444 fact446 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact448 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic29 _ _ _ fact426 fact447 («conditional_rule.indiscrete-loop-blowup-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact449 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact430 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact450 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact449 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact451 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact450 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact452 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic29 _ _ _ fact426 fact451 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact453 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic30 _ _ fact426 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact454 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic2 _ _ fact453 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact455 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic30 _ _ fact426 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact456 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic11 _ _ fact455 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact457 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic11 _ _ fact456 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact458 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic11 _ _ fact457 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact459 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic2 _ _ fact458 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact460 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic18 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact461 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic30 _ _ fact426 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact462 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact463 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic47 _ _ fact462 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact464 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic28 _ _ _ fact426 fact463 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact465 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic2 _ _ fact464 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact466 : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic43 _ _ _ _ fact422 fact438 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact467 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic27 _ _ _ fact426 fact466 («conditional_rule.indiscrete-loop-blowup-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact468 : ParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact430 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact469 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic27 _ _ _ fact426 fact468 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact470 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact427 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact471 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic27 _ _ _ fact426 fact470 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact472 : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic43 _ _ _ _ fact422 fact438 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact473 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic27 _ _ _ fact426 fact472 («conditional_rule.indiscrete-loop-blowup-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact474 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic2 _ _ fact455 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact475 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic30 _ _ fact426 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact476 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic30 _ _ fact426 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact477 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic2 _ _ fact476 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact478 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic11 _ _ fact477 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact479 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact480 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h845 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h844 : T2Space TopologyByExample.LongLine := propLogic4 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact479 h845
    exact h844
theorem fact481 : T1Space TopologyByExample.LongLine :=
  propLogic3 _ _ fact480 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition482 : Nonempty TopologyByExample.LongLine := by
  have h847 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h847
theorem fact483 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h848 : Nonempty TopologyByExample.LongLine := condition482
  propLogic3 _ _ fact481 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact484 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact485 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic32 _ _ _ fact483 fact484 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.LongLine)))
theorem fact486 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact487 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic34 _ _ _ fact483 fact486 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact488 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact487 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact489 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact488 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact490 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h859 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h858 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic3 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact479 h859
    exact h858
theorem fact491 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic31 _ _ _ fact483 fact490 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.LongLine)))
theorem fact492 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact493 : RegularSpace TopologyByExample.LongLine :=
  propLogic5 _ _ _ fact480 fact492 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact494 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic5 _ _ _ fact493 fact492 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact495 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic31 _ _ _ fact483 fact494 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact496 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact497 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact496 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact498 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic31 _ _ _ fact483 fact497 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.LongLine)))
theorem fact499 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact500 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact499 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact501 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact500 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact502 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact501 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact503 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic31 _ _ _ fact483 fact502 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact504 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic30 _ _ fact483 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.LongLine)))
theorem fact505 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact504 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact506 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact507 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact506 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact508 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic33 _ _ _ fact483 fact507 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact509 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic30 _ _ fact483 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact510 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic8 _ _ _ fact508 fact509 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact511 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic11 _ _ fact510 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact512 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact511 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact513 : NormalSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact490 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact514 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic33 _ _ _ fact483 fact513 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.LongLine)))
theorem fact515 : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic8 _ _ _ fact500 fact484 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact516 : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic34 _ _ _ fact483 fact515 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact517 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic33 _ _ _ fact483 fact493 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.LongLine)))
theorem fact518 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic30 _ _ fact483 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.LongLine)))
theorem fact519 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact518 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact520 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic30 _ _ fact483 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.LongLine)))
theorem fact521 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic11 _ _ fact518 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact522 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic30 _ _ fact483 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact523 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact522 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact524 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic11 _ _ fact510 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact525 : T2Space TopologyByExample.RudinArcSpace := inferInstance
theorem fact526 : T1Space TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ fact525 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition527 : Nonempty TopologyByExample.RudinArcSpace := by
  have h923 : Nonempty TopologyByExample.RudinArcSpace := inferInstance
  exact h923
theorem fact528 : TopologyByExample.HasClosedPoint TopologyByExample.RudinArcSpace :=
  have _h924 : Nonempty TopologyByExample.RudinArcSpace := condition527
  propLogic3 _ _ fact526 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact529 : PreconnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact530 : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact531 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ _ fact529 fact530 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact532 : TopologyByExample.ArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic1 _ _ _ fact525 fact531 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact533 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic31 _ _ _ fact528 fact532 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact534 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic17 _ _ fact528 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact535 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_countablyMetacompactSpace
theorem fact536 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic11 _ _ fact535 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact537 : ¬(SigmaCompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic24 _ _ _ fact525 fact536 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact538 : ¬(CompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic2 _ _ fact537 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact539 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic32 _ _ _ fact528 fact538 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact540 : ¬(CompletelyNormalSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_completelyNormalSpace
theorem fact541 : ¬(PerfectlyNormalSpace TopologyByExample.RudinArcSpace) :=
  propLogic11 _ _ fact540 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact542 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic34 _ _ _ fact528 fact541 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact543 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic2 _ _ fact542 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact544 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic2 _ _ fact543 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact545 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic32 _ _ _ fact528 fact540 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact546 : NormalSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact547 : R0Space TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ fact526 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact548 : CompletelyRegularSpace TopologyByExample.RudinArcSpace :=
  propLogic5 _ _ _ fact546 fact547 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact549 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic31 _ _ _ fact528 fact548 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact550 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic31 _ _ _ fact528 fact529 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact551 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic32 _ _ _ fact528 fact535 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact552 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic30 _ _ fact528 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.RudinArcSpace)))
theorem fact553 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic2 _ _ fact552 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact554 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic33 _ _ _ fact528 fact530 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact555 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic30 _ _ fact528 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact556 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic8 _ _ _ fact554 fact555 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact557 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic11 _ _ fact556 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact558 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic2 _ _ fact557 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact559 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic18 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact560 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic11 _ _ fact534 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact561 : LocallyConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ fact530 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact562 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic33 _ _ _ fact528 fact561 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact563 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic33 _ _ _ fact528 fact546 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact564 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic11 _ _ fact535 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact565 : ¬(ParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic11 _ _ fact564 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact566 : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic34 _ _ _ fact528 fact565 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact567 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic33 _ _ _ fact528 fact531 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact568 : RegularSpace TopologyByExample.RudinArcSpace :=
  propLogic4 _ _ fact548 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact569 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic33 _ _ _ fact528 fact568 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact570 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic30 _ _ fact528 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact571 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic2 _ _ fact570 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact572 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic30 _ _ fact528 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact573 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic11 _ _ fact570 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact574 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic30 _ _ fact528 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact575 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic2 _ _ fact574 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact576 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic11 _ _ fact556 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact577 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic11 _ _ fact572 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact578 : Cardinal.mk (WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic3 _ _ fact163 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (WithTopology Bool ⊤)))
theorem fact579 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact580 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact579 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact581 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact188 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact582 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact579 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact583 : TopologyByExample.CountablyMetacompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact582 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology Bool ⊤)))
theorem fact584 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact585 : ¬(TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic13 _ _ _ fact584 fact216 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact586 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact584 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact587 : ParacompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact188 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact588 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic17 _ _ fact528 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact589 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic17 _ _ fact528 («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact590 : ¬(CompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic32 _ _ _ fact528 fact538 («conditional_rule.indiscrete-tail-blowup-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact591 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic34 _ _ _ fact528 fact541 («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact592 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic2 _ _ fact591 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact593 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic2 _ _ fact592 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact594 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic32 _ _ _ fact528 fact540 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact595 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic31 _ _ _ fact528 fact548 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact596 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic31 _ _ _ fact528 fact529 («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact597 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic32 _ _ _ fact528 fact535 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact598 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic30 _ _ fact528 («conditional_rule.indiscrete-tail-blowup-not-zero-dimensional» (X := (TopologyByExample.RudinArcSpace)))
theorem fact599 : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic2 _ _ fact598 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact600 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic33 _ _ _ fact528 fact531 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact601 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic8 _ _ _ fact600 fact588 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact602 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic11 _ _ fact601 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact603 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic2 _ _ fact602 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact604 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic11 _ _ fact589 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact605 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic30 _ _ fact528 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact606 : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic33 _ _ _ fact528 fact561 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact607 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic33 _ _ _ fact528 fact546 («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact608 : ¬(ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic34 _ _ _ fact528 fact565 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact609 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic33 _ _ _ fact528 fact568 («conditional_rule.indiscrete-tail-blowup-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact610 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic30 _ _ fact528 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact611 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic2 _ _ fact610 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact612 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic30 _ _ fact528 («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact613 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic11 _ _ fact610 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact614 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic30 _ _ fact528 («conditional_rule.indiscrete-tail-blowup-not-totally-path-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact615 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic2 _ _ fact614 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact616 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic11 _ _ fact601 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact617 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact618 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact617 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact619 : T2Space TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact618 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact620 : T1Space TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact619 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition621 : Nonempty TopologyByExample.WarsawCircle := by
  have h1099 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h1099
theorem fact622 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h1100 : Nonempty TopologyByExample.WarsawCircle := condition621
  propLogic3 _ _ fact620 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact623 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact618 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact624 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact623 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact625 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic31 _ _ _ fact622 fact624 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact626 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact618 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact627 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact628 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact627 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact629 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic5 _ _ _ fact626 fact628 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact630 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic31 _ _ _ fact622 fact629 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact631 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact632 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact631 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact633 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic31 _ _ _ fact622 fact632 («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact634 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact627 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact635 : TopologyByExample.CountablyParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact634 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact636 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact635 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact637 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic31 _ _ _ fact622 fact636 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact638 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic18 _ («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact639 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact640 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic34 _ _ _ fact622 fact639 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact641 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ _ fact627 fact619 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact642 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic33 _ _ _ fact622 fact641 («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact643 : ParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact627 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact644 : ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic33 _ _ _ fact622 fact643 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact645 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact646 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact645 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact647 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic33 _ _ _ fact622 fact646 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact648 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic33 _ _ _ fact622 fact626 («conditional_rule.indiscrete-tail-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact649 : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable
theorem fact650 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_biconnected
theorem fact651 : ¬(Subsingleton TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact650 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact652 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic20 _ _ _ fact649 fact651 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact653 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.IntegerBroom)) := TopologyByExample.IntegerBroom.not_not_isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition654 : Nonempty TopologyByExample.IntegerBroom := by
  have h1150 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h1150
theorem fact655 : ¬(BaireSpace TopologyByExample.IntegerBroom) :=
  have _h1151 : Nonempty TopologyByExample.IntegerBroom := condition654
  propLogic2 _ _ fact653 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.IntegerBroom)))
theorem fact656 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact657 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact655 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.IntegerBroom)))
theorem fact658 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact659 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem fact660 : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogic2 _ _ fact659 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem fact661 : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogic2 _ _ fact660 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact662 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact663 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact662 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact664 : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact663 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact665 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact656 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact666 : TopologyByExample.CountablyParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact665 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact667 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact666 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact668 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact669 : ¬(DiscreteTopology TopologyByExample.IntegerBroom) :=
  propLogic2 _ _ fact668 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact670 : TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact662 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact671 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IntegerBroom) :=
  propLogic20 _ _ _ fact670 fact651 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact672 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
theorem fact673 : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h1176 : Nonempty TopologyByExample.IntegerBroom := condition654
  propLogic6 _ _ _ fact656 fact672 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact674 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact650 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact675 : ¬(LocallyPathConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact668 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact676 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic2 _ _ fact675 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact677 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogic2 _ _ fact660 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact678 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact662 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact679 : ParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact656 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact680 : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact658 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact681 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact655 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IntegerBroom)))
theorem fact682 : ¬(T1Space TopologyByExample.IntegerBroom) :=
  propLogic94 _ _ _ _ fact649 fact678 fact680 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact683 : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact656 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact684 : ¬(T2Space TopologyByExample.IntegerBroom) :=
  propLogic24 _ _ _ fact683 fact660 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact685 : ¬(TotallyDisconnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact682 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.IntegerBroom)))
theorem fact686 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic21 _ _ _ fact663 fact651 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact687 : ¬(TotallySeparatedSpace TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact684 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact688 : ¬(T25Space TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact684 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact689 : ¬(ZeroDimensionalSpace TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ fact661 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact690 : TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine :=
  propLogic1 _ _ _ fact480 fact496 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact691 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic2 _ _ fact486 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact692 : ¬(DiscreteTopology TopologyByExample.LongLine) :=
  propLogic2 _ _ fact691 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact693 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LongLine) :=
  propLogic50 _ _ _ fact506 fact692 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact694 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.LongLine) :=
  propLogic2 _ _ fact691 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact695 : ¬(Finite TopologyByExample.LongLine) :=
  propLogic11 _ _ fact484 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact696 : T0Space TopologyByExample.LongLine :=
  propLogic3 _ _ fact481 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact697 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LongLine :=
  propLogic6 _ _ _ fact494 fact696 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LongLine)))
theorem fact698 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LongLine) :=
  propLogic11 _ _ fact693 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.LongLine)))
theorem fact699 : ¬(IndiscreteTopology TopologyByExample.LongLine) :=
  propLogic2 _ _ fact486 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact700 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact507 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact701 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongLine) :=
  propLogic7 _ _ _ fact506 fact692 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact702 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.LongLine) :=
  propLogic21 _ _ _ fact494 fact699 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact703 : ¬(Subsingleton TopologyByExample.LongLine) :=
  propLogic11 _ _ fact695 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.LongLine)))
theorem fact704 : ¬(TotallyDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact497 fact692 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact705 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic8 _ _ _ fact507 fact692 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact706 : ¬(TotallySeparatedSpace TopologyByExample.LongLine) :=
  propLogic11 _ _ fact704 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact707 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.LongLine) :=
  propLogic8 _ _ _ fact483 fact484 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact708 : T25Space TopologyByExample.LongLine :=
  propLogic22 _ _ _ fact696 fact493 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact709 : ¬(ZeroDimensionalSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact497 fact699 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact710 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact711 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic2 _ _ fact710 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact712 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic2 _ _ fact711 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact713 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic2 _ _ fact710 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact714 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact715 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact714 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact716 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic7 _ _ _ fact714 fact712 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact717 : T0Space TopologyByExample.LongRay :=
  propLogic3 _ _ fact387 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact718 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic10 _ _ _ fact403 fact712 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact719 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic8 _ _ _ fact715 fact712 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact720 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic11 _ _ fact718 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact721 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic10 _ _ _ fact403 fact713 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact722 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_biconnectedSpace
theorem fact723 : ¬(CompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_compactSpace
theorem fact724 : LocallyConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.locallyConnectedSpace
theorem fact725 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_locallyPathConnectedSpace
theorem fact726 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic14 _ _ _ fact724 fact725 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact727 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_completelyNormalSpace
theorem fact728 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.ultraconnectedSpace
theorem fact729 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic3 _ _ fact728 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact730 : ¬(IndiscreteTopology TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic11 _ _ fact723 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact731 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic12 _ _ _ fact729 fact730 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact732 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic3 _ _ fact728 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact733 : PreconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic3 _ _ fact732 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact734 : CountablyCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.countablyCompactSpace
theorem fact735 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic4 _ _ fact734 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact736 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic3 _ _ fact735 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact737 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic10 _ _ _ fact724 fact725 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact738 : ¬(DiscreteTopology TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic2 _ _ fact737 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact739 : ¬(Subsingleton TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic11 _ _ fact722 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact740 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic20 _ _ _ fact729 fact739 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact741 : ¬(TopologyByExample.HasClosedPoint TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic13 _ _ _ fact728 fact723 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact742 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic11 _ _ fact727 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact743 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic2 _ _ fact742 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact744 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic8 _ _ _ fact734 fact723 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact745 : ¬(R0Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic13 _ _ _ fact728 fact730 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact746 : ¬(RegularSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic11 _ _ fact745 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact747 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.scatteredSpace
theorem fact748 : T0Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition749 : Nonempty TopologyByExample.OmegaOneTailKhalimskyOmegaOne := by
  have h1307 : Nonempty TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.nonempty
  exact h1307
theorem fact750 : ¬(T1Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  have _h1308 : Nonempty TopologyByExample.OmegaOneTailKhalimskyOmegaOne := condition749
  propLogic11 _ _ fact741 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact751 : ¬(T2Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic11 _ _ fact750 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact752 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic11 _ _ fact750 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact753 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic21 _ _ _ fact732 fact739 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact754 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic11 _ _ fact740 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact755 : ¬(T25Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic11 _ _ fact751 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact756 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittCondensedComb := TopologyByExample.OpcHewittCondensedComb.arcConnectedSpace
theorem fact757 : CompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic18 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact758 : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogic47 _ _ fact336 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact759 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittCondensedComb := TopologyByExample.OpcHewittCondensedComb.stronglyConnectedSpace
theorem fact760 : PreconnectedSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic3 _ _ fact759 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact761 : CountablyCompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic4 _ _ fact757 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact762 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic4 _ _ fact761 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact763 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic3 _ _ fact762 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact764 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittCondensedComb :=
  propLogic51 _ _ fact342 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact765 : ¬(LocallyConnectedSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogic45 _ _ fact332 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact766 : ¬(LocallyPathConnectedSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogic45 _ _ fact333 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact767 : ¬(NormalSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogic52 _ _ _ _ fact320 fact326 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact768 : ParacompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic4 _ _ fact757 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact769 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic4 _ _ fact756 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact770 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition771 : Nontrivial TopologyByExample.ContinuumCube := by
  have h1345 : Nontrivial TopologyByExample.ContinuumCube := inferInstance
  exact h1345
theorem fact772 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  have _h1346 : Nontrivial TopologyByExample.ContinuumCube := condition771
  propLogic51 _ _ fact770 («conditional_rule.open-extension-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact773 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition774 : Nonempty TopologyByExample.ContinuumCube := by
  have h1351 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h1351
theorem fact775 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1352 : Nonempty TopologyByExample.ContinuumCube := condition774
  propLogic15 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem fact776 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact777 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ fact776 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact778 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1357 : Nonempty TopologyByExample.ContinuumCube := condition774
  propLogic15 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact779 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic18 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact780 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact779 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))))
theorem fact781 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1364 : Nonempty TopologyByExample.ContinuumCube := condition774
  propLogic15 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact782 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1367 : Nonempty TopologyByExample.ContinuumCube := condition774
  propLogic15 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.ContinuumCube)))
theorem fact783 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic18 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact784 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact785 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic148 _ _ _ fact784 fact772 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact786 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact784 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact787 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact786 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact788 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic61 _ _ fact787 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact789 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic61 _ _ fact786 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact790 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1382 : Nonempty TopologyByExample.ContinuumCube := condition774
  propLogic15 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem fact791 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic18 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact792 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic18 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact793 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1389 : Nonempty TopologyByExample.ContinuumCube := condition774
  propLogic15 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact794 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1392 : Nonempty TopologyByExample.ContinuumCube := condition774
  propLogic15 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact795 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact796 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact797 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ fact795 fact796 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact798 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  propLogic53 _ _ fact797 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact799 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact800 : T1Space TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact799 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact801 : T0Space TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact800 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact802 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic61 _ _ fact801 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact803 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1405 : Nonempty TopologyByExample.ContinuumCube := condition774
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact804 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1408 : Nonempty TopologyByExample.ContinuumCube := condition774
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ContinuumCube)))
theorem fact805 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1411 : Nonempty TopologyByExample.ContinuumCube := condition774
  propLogic15 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact806 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1414 : Nonempty TopologyByExample.ContinuumCube := condition774
  propLogic15 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact807 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1417 : Nonempty TopologyByExample.ContinuumCube := condition774
  propLogic15 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.ContinuumCube)))
theorem fact808 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1420 : Nonempty TopologyByExample.ContinuumCube := condition774
  propLogic15 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact809 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1423 : Nonempty TopologyByExample.ContinuumCube := condition774
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ContinuumCube)))
theorem fact810 : TopologyByExample.ArcConnectedSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact158 (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact811 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic16 _ _ fact247 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact812 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic54 _ _ _ fact810 fact811 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact813 : RegularSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic19 _ _ fact232 («conditional_rule.countable-power-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact814 : SecondCountableTopology (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic19 _ _ fact236 («conditional_rule.countable-power-second-countable» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact815 : HereditarilyLindelofSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact814 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact816 : PerfectlyNormalSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic25 _ _ _ fact813 fact815 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact817 : CompletelyNormalSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact816 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact818 : CompletelyNormalSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic19 _ _ fact817 («conditional_rule.open-extension-completely-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact819 : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic18 _ («conditional_rule.open-extension-connected» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact820 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic18 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact821 : NormalSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic18 _ («conditional_rule.open-extension-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact822 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic18 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact823 : ¬(T0Space (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic16 _ _ fact241 («conditional_rule.countable-power-t0» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact824 : ¬(T0Space (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) :=
  propLogic16 _ _ fact823 («conditional_rule.open-extension-t0» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact825 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact826 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact827 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic11 _ _ fact826 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact828 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic11 _ _ fact827 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact829 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic131 _ _ _ fact825 fact828 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition830 : Nonempty TopologyByExample.InterlockingInterval := by
  have h1462 : Nonempty TopologyByExample.InterlockingInterval := inferInstance
  exact h1462
theorem fact831 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1463 : Nonempty TopologyByExample.InterlockingInterval := condition830
  propLogic15 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.InterlockingInterval)))
theorem fact832 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact833 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
theorem fact834 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic2 _ _ fact833 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact835 : ¬(CompletelyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic12 _ _ _ fact832 fact834 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact836 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic53 _ _ fact835 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem fact837 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1472 : Nonempty TopologyByExample.InterlockingInterval := condition830
  propLogic15 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact838 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic18 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact839 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic18 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact840 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic3 _ _ fact839 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))))
theorem fact841 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1481 : Nonempty TopologyByExample.InterlockingInterval := condition830
  propLogic15 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.InterlockingInterval)))
theorem fact842 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1484 : Nonempty TopologyByExample.InterlockingInterval := condition830
  propLogic15 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.InterlockingInterval)))
theorem fact843 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic18 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.InterlockingInterval)))
theorem fact844 : ¬(TotallyDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic11 _ _ fact827 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact845 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic59 _ _ fact844 («conditional_rule.open-extension-dispersion-point» (X := (TopologyByExample.InterlockingInterval)))
theorem fact846 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact847 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic148 _ _ _ fact846 fact829 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact848 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact832 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact849 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic61 _ _ fact848 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact850 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact846 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact851 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic61 _ _ fact850 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact852 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1503 : Nonempty TopologyByExample.InterlockingInterval := condition830
  propLogic15 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.InterlockingInterval)))
theorem fact853 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic18 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem fact854 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic18 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact855 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic18 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact856 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1512 : Nonempty TopologyByExample.InterlockingInterval := condition830
  propLogic15 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem fact857 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1515 : Nonempty TopologyByExample.InterlockingInterval := condition830
  propLogic15 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact858 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InterlockingInterval) :=
  propLogic2 _ _ fact826 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact859 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic53 _ _ fact858 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.InterlockingInterval)))
theorem fact860 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic18 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact861 : ¬(T0Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic53 _ _ fact826 («conditional_rule.open-extension-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact862 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1526 : Nonempty TopologyByExample.InterlockingInterval := condition830
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact863 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1529 : Nonempty TopologyByExample.InterlockingInterval := condition830
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.InterlockingInterval)))
theorem fact864 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1532 : Nonempty TopologyByExample.InterlockingInterval := condition830
  propLogic15 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact865 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1535 : Nonempty TopologyByExample.InterlockingInterval := condition830
  propLogic15 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact866 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1538 : Nonempty TopologyByExample.InterlockingInterval := condition830
  propLogic15 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.InterlockingInterval)))
theorem fact867 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1541 : Nonempty TopologyByExample.InterlockingInterval := condition830
  propLogic15 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.InterlockingInterval)))
theorem fact868 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1544 : Nonempty TopologyByExample.InterlockingInterval := condition830
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.InterlockingInterval)))
theorem fact869 : T2Space TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact870 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_countablyMetacompactSpace
theorem fact871 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic11 _ _ fact870 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact872 : ¬(SigmaCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic24 _ _ _ fact869 fact871 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact873 : ¬(CompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic2 _ _ fact872 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact874 : ¬(CompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic16 _ _ fact873 («conditional_rule.pathless-cone-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact875 : ¬(CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_completelyNormalSpace
theorem fact876 : ¬(PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic11 _ _ fact875 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact877 : ¬(PerfectlyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic47 _ _ fact876 («conditional_rule.pathless-cone-perfectly-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact878 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic2 _ _ fact877 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact879 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic2 _ _ fact878 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact880 : ¬(CompletelyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic47 _ _ fact875 («conditional_rule.pathless-cone-completely-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact881 : NormalSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact882 : T1Space TopologyByExample.RudinBernsteinSpace :=
  propLogic3 _ _ fact869 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact883 : R0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic3 _ _ fact882 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact884 : CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic5 _ _ _ fact881 fact883 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact885 : CompletelyRegularSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic3 _ _ fact884 (fun _ ↦ «conditional_rule.pathless-cone-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact886 : PreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic18 _ («conditional_rule.pathless-cone-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact887 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic47 _ _ fact870 («conditional_rule.pathless-cone-countably-metacompact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact888 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic45 _ _ fact873 («conditional_rule.pathless-cone-weakly-locally-compact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact889 : ¬(DiscreteTopology (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic2 _ _ fact888 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact890 : T0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic3 _ _ fact882 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact891 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic6 _ _ _ fact884 fact890 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact892 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic62 _ _ fact891 («conditional_rule.pathless-cone-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact893 : TopologyByExample.HasClosedPoint (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic18 _ («conditional_rule.pathless-cone-has-closed-point» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact894 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact895 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic3 _ _ fact894 (fun _ ↦ «conditional_rule.pathless-cone-paths» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact896 : ¬(LocallyPathConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic13 _ _ _ fact895 fact889 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact897 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic2 _ _ fact896 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact898 : LocallyConnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact899 : LocallyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic46 _ _ fact898 («conditional_rule.pathless-cone-locally-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact900 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic11 _ _ fact870 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact901 : ¬(NormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic45 _ _ fact900 («conditional_rule.pathless-cone-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact902 : ¬(ParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic11 _ _ fact900 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact903 : ¬(ParacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic16 _ _ fact902 («conditional_rule.pathless-cone-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact904 : ¬(CountablyCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic2 _ _ fact900 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact905 : ¬(∀ s : Set TopologyByExample.RudinBernsteinSpace, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic13 _ _ _ fact882 fact904 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.RudinBernsteinSpace)) (h2 := h2))
theorem fact906 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic7 _ _ _ fact881 fact905 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact907 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic47 _ _ fact906 («conditional_rule.pathless-cone-pseudocompact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact908 : RegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic4 _ _ fact884 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact909 : RegularSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic62 _ _ fact908 («conditional_rule.pathless-cone-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact910 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic11 _ _ fact907 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact911 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic149 _ _ _ _ fact886 fact899 fact910 (fun _ _ _ ↦ «conditional_rule.connected-locally-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact912 : T0Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic62 _ _ fact890 («conditional_rule.pathless-cone-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact913 : T1Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic62 _ _ fact882 («conditional_rule.pathless-cone-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact914 : T2Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic3 _ _ fact869 (fun _ ↦ «conditional_rule.pathless-cone-t2» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact915 : ¬(TotallyDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic10 _ _ _ fact886 fact889 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact916 : ¬(TotallySeparatedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic11 _ _ fact915 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact917 : T25Space TopologyByExample.RudinBernsteinSpace :=
  propLogic4 _ _ fact891 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact918 : T25Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic62 _ _ fact917 («conditional_rule.pathless-cone-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact919 : ¬(ZeroDimensionalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic10 _ _ _ fact899 fact877 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact920 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact921 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact922 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem fact923 : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogic11 _ _ fact922 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact924 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic14 _ _ _ fact921 fact923 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact925 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact926 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact927 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact928 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic11 _ _ fact927 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact929 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact928 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact930 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact929 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact931 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact932 : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact931 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact933 : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic21 _ _ _ fact932 fact928 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact934 : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact933 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact935 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact936 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact935 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact937 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact936 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact938 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact926 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact939 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact938 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact940 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact939 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact941 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact942 : ¬(DiscreteTopology TopologyByExample.PosetTwoZeros) :=
  propLogic65 _ _ _ fact926 fact941 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact943 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PosetTwoZeros) :=
  propLogic20 _ _ _ fact936 fact923 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact944 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact921 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition945 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1669 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1669
theorem fact946 : TopologyByExample.HasClosedPoint TopologyByExample.PosetTwoZeros :=
  have _h1670 : Nonempty TopologyByExample.PosetTwoZeros := condition945
  propLogic6 _ _ _ fact926 fact944 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact947 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PosetTwoZeros) :=
  propLogic11 _ _ fact922 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact948 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic11 _ _ fact925 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact949 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic24 _ _ _ fact921 fact942 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact950 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact935 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact951 : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact920 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact952 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact953 : ParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact926 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact954 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ _ fact952 fact936 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact955 : TopologyByExample.PathPreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact954 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact956 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic94 _ _ _ _ fact931 fact952 fact928 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact957 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic11 _ _ fact948 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact958 : ¬(TotallyDisconnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic7 _ _ _ fact950 fact942 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact959 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic8 _ _ _ fact951 fact942 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact960 : ¬(TotallySeparatedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic11 _ _ fact957 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact961 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogic11 _ _ fact957 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact962 : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact926 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact963 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic10 _ _ _ fact950 fact928 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact964 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact965 : Countable ℚ := inferInstance
theorem fact966 : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogic3 _ _ fact965 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem fact967 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact968 : ¬(CompactSpace ℚ) :=
  propLogic2 _ _ fact967 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact969 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
theorem fact970 : ¬(TopologyByExample.ScatteredSpace ℚ) :=
  propLogic63 _ _ _ fact969 fact964 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℚ)) (h2 := h2))
theorem fact971 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ℚ) :=
  propLogic14 _ _ _ fact965 fact970 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (ℚ)))
theorem fact972 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact973 : PerfectlyNormalSpace ℚ :=
  propLogic4 _ _ fact972 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℚ)))
theorem fact974 : CompletelyNormalSpace ℚ :=
  propLogic3 _ _ fact973 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℚ)))
theorem fact975 : ParacompactSpace ℚ :=
  propLogic4 _ _ fact972 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem fact976 : T2Space ℚ :=
  propLogic4 _ _ fact972 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact977 : NormalSpace ℚ :=
  propLogic5 _ _ _ fact975 fact976 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem fact978 : RegularSpace ℚ :=
  propLogic4 _ _ fact972 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact979 : R0Space ℚ :=
  propLogic3 _ _ fact978 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (ℚ)))
theorem fact980 : CompletelyRegularSpace ℚ :=
  propLogic5 _ _ _ fact977 fact979 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (ℚ)))
theorem fact981 : TopologyByExample.CountablyParacompactSpace ℚ :=
  propLogic3 _ _ fact973 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℚ)))
theorem fact982 : TopologyByExample.CountablyMetacompactSpace ℚ :=
  propLogic3 _ _ fact981 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℚ)))
theorem fact983 : ¬(DiscreteTopology ℚ) :=
  propLogic2 _ _ fact967 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact984 : FirstCountableTopology ℚ :=
  propLogic3 _ _ fact972 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact985 : TopologyByExample.SubmetrizableSpace ℚ :=
  propLogic4 _ _ fact972 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℚ)))
theorem fact986 : TopologyByExample.FunctionallyHausdorffSpace ℚ :=
  propLogic3 _ _ fact985 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℚ)))
theorem fact987 : T1Space ℚ :=
  propLogic3 _ _ fact976 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition988 : Nonempty ℚ := by
  have h1743 : Nonempty ℚ := inferInstance
  exact h1743
theorem fact989 : TopologyByExample.HasClosedPoint ℚ :=
  have _h1744 : Nonempty ℚ := condition988
  propLogic3 _ _ fact987 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℚ)))
theorem fact990 : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogic21 _ _ _ fact966 fact983 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem fact991 : ZeroDimensionalSpace ℚ :=
  propLogic22 _ _ _ fact965 fact980 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact992 : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic13 _ _ _ fact976 fact990 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem fact993 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic50 _ _ _ fact991 fact992 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (ℚ)))
theorem fact994 : ¬(Subsingleton ℚ) :=
  have _h1755 : Nonempty ℚ := condition988
  propLogic11 _ _ fact969 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
theorem fact995 : T0Space ℚ :=
  propLogic3 _ _ fact987 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact996 : TotallySeparatedSpace ℚ :=
  propLogic25 _ _ _ fact991 fact995 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℚ)))
theorem fact997 : TotallyDisconnectedSpace ℚ :=
  propLogic3 _ _ fact996 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℚ)))
theorem fact998 : TopologyByExample.TotallyPathDisconnectedSpace ℚ :=
  propLogic0 _ _ _ fact965 fact987 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℚ)))
theorem fact999 : T25Space ℚ :=
  propLogic4 _ _ fact986 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℚ)))
theorem fact1000 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogic2 _ _ fact541 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1001 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogic2 _ _ fact1000 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1002 : ¬(∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) := by
  have h1773 : (∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.RudinArcSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.RudinArcSpace)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.RudinArcSpace)
  have h1772 : ¬(∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) := propLogic11 (CompletelyNormalSpace TopologyByExample.RudinArcSpace) (∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) fact540 h1773
  exact h1772
theorem fact1003 : ¬(DiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogic2 _ _ fact1002 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1004 : T0Space TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ fact526 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1005 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinArcSpace :=
  propLogic6 _ _ _ fact548 fact1004 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1006 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RudinArcSpace) :=
  propLogic150 _ _ _ _ _ fact1004 fact546 fact561 fact540 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1007 : ¬(IndiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogic2 _ _ fact541 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1008 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic1 _ _ _ fact525 fact530 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1009 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinArcSpace) :=
  propLogic7 _ _ _ fact1008 fact1003 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1010 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic8 _ _ _ fact547 fact1007 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1011 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic9 _ _ _ fact546 fact1010 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1012 : ¬(TotallyDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic10 _ _ _ fact529 fact1003 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1013 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic8 _ _ _ fact530 fact1003 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1014 : ¬(TotallySeparatedSpace TopologyByExample.RudinArcSpace) :=
  propLogic11 _ _ fact1012 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1015 : T25Space TopologyByExample.RudinArcSpace :=
  propLogic4 _ _ fact1005 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1016 : ¬(ZeroDimensionalSpace TopologyByExample.RudinArcSpace) :=
  propLogic10 _ _ _ fact561 fact541 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1017 : T2Space TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1018 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinRealcompactification.not_realcompactSpace_original
theorem fact1019 : ¬(CompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic50 _ _ _ fact1017 fact1018 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1020 : ¬(CompletelyNormalSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_completelyNormalSpace
theorem fact1021 : ¬(PerfectlyNormalSpace TopologyByExample.RudinDowker.Space) :=
  propLogic11 _ _ fact1020 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1022 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinDowker.Space) :=
  propLogic2 _ _ fact1021 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1023 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinDowker.Space) :=
  propLogic2 _ _ fact1022 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1024 : NormalSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1025 : T1Space TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ fact1017 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1026 : R0Space TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ fact1025 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1027 : CompletelyRegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic5 _ _ _ fact1024 fact1026 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1028 : TopologyByExample.HasIsolatedPoint TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1029 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_scatteredSpace
theorem fact1030 : ¬(DiscreteTopology TopologyByExample.RudinDowker.Space) :=
  propLogic2 _ _ fact1029 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1031 : ¬(Subsingleton TopologyByExample.RudinDowker.Space) :=
  propLogic11 _ _ fact1030 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1032 : ¬(PreconnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic124 _ _ _ _ fact1025 fact1028 fact1031 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1033 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_countablyParacompactSpace
theorem fact1034 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic12 _ _ _ fact1024 fact1033 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1035 : T0Space TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ fact1025 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1036 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinDowker.Space :=
  propLogic6 _ _ _ fact1027 fact1035 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinDowker.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1037 : Nonempty TopologyByExample.RudinDowker.Space := by
  have h1828 : Nonempty TopologyByExample.RudinDowker.Space := inferInstance
  exact h1828
theorem fact1038 : TopologyByExample.HasClosedPoint TopologyByExample.RudinDowker.Space :=
  have _h1829 : Nonempty TopologyByExample.RudinDowker.Space := condition1037
  propLogic3 _ _ fact1025 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1039 : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1040 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space :=
  propLogic6 _ _ _ fact1039 fact1025 (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1041 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic4 _ _ fact1040 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1042 : ¬(LocallyPathConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic13 _ _ _ fact1041 fact1030 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1043 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic2 _ _ fact1042 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1044 : RegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic4 _ _ fact1027 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1045 : ZeroDimensionalSpace TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ _ fact1039 fact1044 (fun _ _ ↦ «conditional_rule.p-space-regular-zero-dimensional» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1046 : ¬(LocallyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic50 _ _ _ fact1045 fact1021 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1047 : ¬(ParacompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic11 _ _ fact1033 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1048 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic11 _ _ fact1032 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1049 : TotallySeparatedSpace TopologyByExample.RudinDowker.Space :=
  propLogic22 _ _ _ fact1039 fact1036 (fun _ _ ↦ «conditional_rule.p-space-functionally-hausdorff-totally-separated» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1050 : TotallyDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ fact1049 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1051 : T25Space TopologyByExample.RudinDowker.Space :=
  propLogic4 _ _ fact1036 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1052 : TopologyByExample.ArcConnectedSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.arcConnectedSpace
theorem fact1053 : CompactSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.compactSpace
theorem fact1054 : TopologyByExample.PathPreconnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic4 _ _ fact1052 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1055 : PreconnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic3 _ _ fact1054 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1056 : CountablyCompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic4 _ _ fact1053 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1057 : TopologyByExample.CountablyParacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic4 _ _ fact1056 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1058 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic3 _ _ fact1057 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1059 : TopologyByExample.HasClosedPoint TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.hasClosedPoint
theorem fact1060 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SierpinskiCircle) := TopologyByExample.SierpinskiCircle.not_locallyArcConnectedSpace
theorem fact1061 : LocallyPathConnectedSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.locallyPathConnectedSpace
theorem fact1062 : LocallyConnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic3 _ _ fact1061 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1063 : ParacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic4 _ _ fact1053 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1064 : T0Space TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.t0Space
theorem fact1065 : ¬(T1Space TopologyByExample.SierpinskiCircle) := TopologyByExample.SierpinskiCircle.not_t1Space
theorem fact1066 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact1067 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact1066 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1068 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact1067 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact1069 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic108 _ _ _ fact1068 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1070 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1071 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1879 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1878 : T2Space TopologyByExample.OmegaOne := propLogic4 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1070 h1879
    exact h1878
theorem fact1072 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1073 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic5 _ _ _ fact1071 fact1072 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1074 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic5 _ _ _ fact1073 fact1072 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1075 : CompletelyRegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact267 fact1074 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1076 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1077 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact1076 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact1078 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact1077 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact1079 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact1078 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOne)))
theorem fact1080 : TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact270 fact1079 («conditional_rule.sum-countably-metacompact» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1081 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1082 : T0Space TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact1081 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1083 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ _ fact1074 fact1082 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOne)))
theorem fact1084 : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact272 fact1083 («conditional_rule.sum-functionally-hausdorff» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1085 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic108 _ _ _ fact1067 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1086 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1902 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h1901 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic3 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact1070 h1902
    exact h1901
theorem fact1087 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact1086 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1088 : NormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact263 fact1087 («conditional_rule.sum-normal» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1089 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1090 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic8 _ _ _ fact1077 fact1089 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1091 : ¬(ParacompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic108 _ _ _ fact1090 («conditional_rule.sum-paracompact» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1092 : ¬(PerfectlyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic108 _ _ _ fact1066 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1093 : RegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact273 fact1073 («conditional_rule.sum-regular» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1094 : T0Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact276 fact1082 («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1095 : T1Space TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact1071 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1096 : T1Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact265 fact1095 («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1097 : T2Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact262 fact1071 («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1098 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ _ fact1081 fact1095 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1099 : TotallyDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact264 fact1098 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1100 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact1098 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1101 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact277 fact1100 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1102 : ¬(TotallySeparatedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic111 _ _ _ fact278 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1103 : T25Space TopologyByExample.OmegaOne :=
  propLogic22 _ _ _ fact1082 fact1073 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1104 : T25Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact279 fact1103 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1105 : ¬(ZeroDimensionalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic111 _ _ _ fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1106 : T2Space TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.t2Space
theorem fact1107 : T1Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact1106 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedRudinArc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1108 : Nonempty TopologyByExample.HewittCondensedRudinArc := by
  have h1941 : Nonempty TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h1941
theorem fact1109 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedRudinArc :=
  have _h1942 : Nonempty TopologyByExample.HewittCondensedRudinArc := condition1108
  propLogic3 _ _ fact1107 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1110 : T25Space TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.t25Space
theorem fact1111 : T2Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact1110 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1112 : T1Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact1111 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1113 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := by
  have h1949 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := inferInstance
  exact h1949
theorem fact1114 : TopologyByExample.HasClosedPoint TopologyByExample.KModifiedHewittCorkscrew.Space :=
  have _h1950 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := condition1113
  propLogic3 _ _ fact1112 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1115 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
theorem fact1116 : PreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact1115 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1117 : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
theorem fact1118 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic1 _ _ _ fact1106 fact1117 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1119 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic117 _ _ _ _ fact1116 fact1118 fact1106 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1120 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.stronglyConnectedSpace
theorem fact1121 : PreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact1120 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1122 : LocallyPathConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.locallyPathConnectedSpace
theorem fact1123 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ _ fact1121 fact1122 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1124 : TopologyByExample.ArcConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic1 _ _ _ fact1111 fact1123 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1125 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic73 _ _ _ _ _ fact1109 fact1114 fact1119 fact1124 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1126 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic73 _ _ _ _ _ fact1109 fact1114 fact1116 fact1121 («conditional_rule.wedge-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1127 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
theorem fact1128 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space))) :=
  propLogic137 _ _ _ _ _ fact1109 fact1114 fact1127 («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1129 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic18 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1130 : LocallyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact1117 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1131 : LocallyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact1122 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1132 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic75 _ _ _ _ _ fact1109 fact1114 fact1130 fact1131 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1133 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ _ fact1116 fact1117 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1134 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic75 _ _ _ _ _ fact1109 fact1114 fact1133 fact1123 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1135 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic75 _ _ _ _ _ fact1109 fact1114 fact1115 fact1120 («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1136 : T0Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact1107 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1137 : T0Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact1112 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1138 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic75 _ _ _ _ _ fact1109 fact1114 fact1136 fact1137 («conditional_rule.wedge-t0» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1139 : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic75 _ _ _ _ _ fact1109 fact1114 fact1107 fact1112 («conditional_rule.wedge-t1» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1140 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic75 _ _ _ _ _ fact1109 fact1114 fact1106 fact1111 («conditional_rule.wedge-t2» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1141 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic89 _ _ _ _ _ fact426 fact483 fact427 fact690 («conditional_rule.wedge-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1142 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic90 _ _ _ _ _ fact426 fact483 fact484 («conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1143 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic89 _ _ _ _ _ fact426 fact483 fact439 fact490 («conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1144 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic89 _ _ _ _ _ fact426 fact483 fact447 fact497 («conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1145 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic89 _ _ _ _ _ fact426 fact483 fact451 fact502 («conditional_rule.wedge-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1146 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic18 _ («conditional_rule.wedge-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1147 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic91 _ _ _ _ _ fact426 fact483 fact432 fact700 («conditional_rule.wedge-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1148 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic92 _ _ _ _ _ fact426 fact483 fact434 («conditional_rule.wedge-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1149 : NormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic91 _ _ _ _ _ fact426 fact483 fact466 fact513 («conditional_rule.wedge-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1150 : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic93 _ _ _ _ _ fact426 fact483 fact515 («conditional_rule.wedge-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1151 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic91 _ _ _ _ _ fact426 fact483 fact470 fact496 («conditional_rule.wedge-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1152 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic92 _ _ _ _ _ fact426 fact483 fact463 («conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1153 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic118 _ _ _ _ _ fact820 fact483 fact812 fact690 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1154 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic118 _ _ _ _ _ fact820 fact483 fact818 fact490 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1155 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic118 _ _ _ _ _ fact820 fact483 fact819 fact497 («conditional_rule.wedge-connected» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1156 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic18 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1157 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic122 _ _ _ _ _ fact820 fact483 fact821 fact513 («conditional_rule.wedge-normal» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1158 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic122 _ _ _ _ _ fact820 fact483 fact822 fact496 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1159 : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine))) :=
  propLogic151 _ _ _ _ _ fact820 fact483 fact824 («conditional_rule.wedge-t0» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared03
