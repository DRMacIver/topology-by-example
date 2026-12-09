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
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.ContinuumCube
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RoyLattice
public import TopologyByExample.Spaces.ScatteredDoubleSolomon
public import TopologyByExample.Spaces.SierpinskiCircle
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SolomonFamilies
public import TopologyByExample.Spaces.SolomonScattered
import TopologyByExample.Spaces.ThomasPlank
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
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HalfDiscArcs
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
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
public import TopologyByExample.Theorems.SineCurveArcs
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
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
public import TopologyByExample.Theorems.UpperPlaneMetacompactExamples
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared base-space witness facts (shard 02).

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
theorem fact0 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact1 : T2Space TopologyByExample.Appert :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact2 : T1Space TopologyByExample.Appert :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact3 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact4 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact5 : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogic25 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact6 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact7 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact8 : Countable TopologyByExample.Appert := inferInstance
theorem fact9 : Cardinal.mk TopologyByExample.Appert < Cardinal.continuum :=
  propLogic3 _ _ fact8 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Appert)))
theorem fact10 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic39 _ _ _ _ fact7 fact2 fact4 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact11 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact12 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic2 _ _ _ fact7 fact2 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact13 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic20 _ _ _ fact12 fact4 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact14 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact15 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert) :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact16 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Appert) :=
  propLogic1 _ _ fact15 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Appert)))
theorem fact17 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact18 : NormalSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact19 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact20 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact21 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic40 _ _ _ _ _ fact18 fact1 fact19 fact20 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact22 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact21 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact23 : ¬(PreconnectedSpace TopologyByExample.Appert) :=
  propLogic25 _ _ _ fact20 fact4 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact24 : TopologyByExample.MetacompactSpace TopologyByExample.Appert :=
  propLogic23 _ _ _ fact19 fact1 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Appert)))
theorem fact25 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact24 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Appert)))
theorem fact26 : PerfectlyNormalSpace TopologyByExample.Appert :=
  propLogic41 _ _ _ _ fact8 fact2 fact18 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact27 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact26 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem fact28 : ¬(Finite TopologyByExample.Appert) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Appert)))
theorem fact29 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Appert)))
theorem fact30 : LindelofSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.Appert)))
theorem fact31 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact32 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Appert) :=
  propLogic16 _ _ _ fact31 fact4 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact33 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic16 _ _ _ fact20 fact4 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact34 : ¬(LocallyPathConnectedSpace TopologyByExample.Appert) :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact35 : ParacompactSpace TopologyByExample.Appert :=
  propLogic24 _ _ _ fact30 fact27 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.Appert)))
theorem fact36 : RegularSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact22 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact37 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Appert) :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.Appert)))
theorem fact38 : T0Space TopologyByExample.Appert :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact39 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact20 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Appert)))
theorem fact40 : T25Space TopologyByExample.Appert :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Appert)))
theorem fact41 : T2Space TopologyByExample.Balogh.Arcs := inferInstance
theorem fact42 : PreconnectedSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact43 : LocallyPathConnectedSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact44 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic13 _ _ _ fact42 fact43 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact45 : TopologyByExample.ArcConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic22 _ _ _ fact41 fact44 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact46 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Arcs) := TopologyByExample.Balogh.not_countablyMetacompactArcs
theorem fact47 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact48 : ¬(SigmaCompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic16 _ _ _ fact41 fact47 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact49 : ¬(CompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact48 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact50 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact51 : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Arcs) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact52 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact53 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact54 : CompletelyNormalSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact55 : NormalSpace TopologyByExample.Balogh.Arcs :=
  propLogic4 _ _ fact54 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact56 : T1Space TopologyByExample.Balogh.Arcs :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact57 : R0Space TopologyByExample.Balogh.Arcs :=
  propLogic3 _ _ fact56 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact58 : CompletelyRegularSpace TopologyByExample.Balogh.Arcs :=
  propLogic23 _ _ _ fact55 fact57 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact59 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Balogh.Arcs) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact60 : ¬(DiscreteTopology TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact59 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact61 : T0Space TopologyByExample.Balogh.Arcs :=
  propLogic3 _ _ fact56 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact62 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Balogh.Arcs :=
  propLogic2 _ _ _ fact58 fact61 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact63 : TopologyByExample.HasClosedPoint TopologyByExample.Balogh.Arcs :=
  have _h108 : Nonempty TopologyByExample.Balogh.Arcs := inferInstance
  propLogic3 _ _ fact56 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact64 : ¬(IndiscreteTopology TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact65 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic22 _ _ _ fact41 fact43 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact66 : LocallyConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic3 _ _ fact43 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact67 : ¬(ParacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact68 : RegularSpace TopologyByExample.Balogh.Arcs :=
  propLogic4 _ _ fact58 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact69 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Arcs) :=
  propLogic27 _ _ _ fact65 fact60 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact70 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic6 _ _ _ fact58 fact64 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact71 : ¬(TotallyDisconnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic7 _ _ _ fact42 fact60 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact72 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic8 _ _ _ fact43 fact60 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact73 : ¬(TotallySeparatedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact74 : T25Space TopologyByExample.Balogh.Arcs :=
  propLogic4 _ _ fact62 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact75 : ¬(ZeroDimensionalSpace TopologyByExample.Balogh.Arcs) :=
  propLogic7 _ _ _ fact66 fact51 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact76 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.totallyPathDisconnectedSpace
theorem fact77 : ¬(ParacompactSpace TopologyByExample.BingHBernsteinSpace) := TopologyByExample.BingHBernsteinSpace.not_paracompactSpace
theorem fact78 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic1 _ _ fact77 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact79 : ¬(DiscreteTopology TopologyByExample.BingHBernsteinSpace) :=
  propLogic1 _ _ fact78 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact80 : ¬(Subsingleton TopologyByExample.BingHBernsteinSpace) :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact81 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic15 _ _ _ fact76 fact80 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact82 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact83 : ¬(CompactSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic1 _ _ fact77 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact84 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic1 _ _ fact78 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact85 : PerfectlyNormalSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.perfectlyNormalSpace
theorem fact86 : CompletelyNormalSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact87 : NormalSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact88 : R0Space TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact85 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact89 : CompletelyRegularSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic23 _ _ _ fact87 fact88 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact90 : PreconnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.preconnectedSpace
theorem fact91 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact92 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact91 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact93 : T2Space TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.t2Space
theorem fact94 : T1Space TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact93 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact95 : T0Space TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact94 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact96 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic2 _ _ _ fact89 fact95 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact97 : TopologyByExample.HasClosedPoint TopologyByExample.BingHBernsteinSpace :=
  have _h167 : Nonempty TopologyByExample.BingHBernsteinSpace := inferInstance
  propLogic3 _ _ fact94 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact98 : LocallyConnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.locallyConnectedSpace
theorem fact99 : ¬(LocallyPathConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic20 _ _ _ fact76 fact79 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact100 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BingHBernsteinSpace) :=
  propLogic9 _ _ _ fact98 fact99 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact101 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact102 : RegularSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact103 : ¬(TotallyDisconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic7 _ _ _ fact90 fact79 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact104 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic9 _ _ _ fact94 fact103 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact105 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic8 _ _ _ fact97 fact83 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact106 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic5 _ _ _ fact87 fact105 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact107 : ¬(TotallySeparatedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact108 : T25Space TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact109 : ¬(ZeroDimensionalSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic7 _ _ _ fact98 fact77 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact110 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact111 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact112 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact113 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact114 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact113 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact115 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact114 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem fact116 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact117 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ _ fact111 fact116 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact118 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact117 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact119 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact120 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact121 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact122 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact121 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact123 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact122 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact124 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact125 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic42 _ _ _ _ fact111 fact116 fact124 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact126 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact127 : T1Space TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact116 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact128 : T0Space TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact129 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ _ fact118 fact128 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.ContinuumCube)))
theorem fact130 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h222 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact131 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact132 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact131 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact133 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact132 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact134 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ _ fact111 fact116 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact135 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact111 fact124 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact136 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic5 _ _ _ fact134 fact135 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact137 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ fact133 fact136 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-strongly-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact138 : ParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact139 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact140 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic23 _ _ _ fact116 fact139 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact141 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact120 fact126 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact142 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic8 _ _ _ fact132 fact126 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact143 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact144 : T25Space TopologyByExample.ContinuumCube :=
  propLogic24 _ _ _ fact128 fact140 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact145 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact133 fact113 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact146 : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.hasDispersionPoint
theorem fact147 : TopologyByExample.BiconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact146 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact148 : ¬(CompactSpace TopologyByExample.DispersionCantorChain) := TopologyByExample.DispersionCantorChain.not_compactSpace
theorem fact149 : ¬(Finite TopologyByExample.DispersionCantorChain) :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact150 : ¬(Subsingleton TopologyByExample.DispersionCantorChain) :=
  propLogic0 _ _ fact149 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact151 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ _ fact147 fact150 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact152 : ParacompactSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.paracompactSpace
theorem fact153 : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.stronglyConnectedSpace
theorem fact154 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic8 _ _ _ fact146 fact148 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact155 : ¬(NormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic9 _ _ _ fact153 fact154 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact156 : ¬(T2Space TopologyByExample.DispersionCantorChain) :=
  propLogic27 _ _ _ fact152 fact155 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact157 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact158 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact159 : ¬(CompletelyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact155 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact160 : TopologyByExample.PseudocompactSpace TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact153 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact161 : TopologyByExample.CountablyParacompactSpace TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact152 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact162 : ¬(CountablyCompactSpace TopologyByExample.DispersionCantorChain) :=
  propLogic20 _ _ _ fact152 fact148 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact163 : ¬(CompletelyRegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogic43 _ _ _ _ fact160 fact161 fact162 (fun _ _ _ ↦ «conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact164 : PreconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact153 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact165 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DispersionCantorChain) :=
  propLogic44 _ _ _ _ fact152 fact146 fact148 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact166 : ¬(DiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact165 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact167 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ _ fact153 fact150 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact168 : T1Space TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.t1Space
theorem fact169 : TopologyByExample.HasClosedPoint TopologyByExample.DispersionCantorChain :=
  have _h289 : Nonempty TopologyByExample.DispersionCantorChain := inferInstance
  propLogic3 _ _ fact168 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact170 : ¬(PreirreducibleSpace TopologyByExample.DispersionCantorChain) :=
  propLogic27 _ _ _ fact161 fact162 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact171 : ¬(IndiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact172 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ _ fact147 fact166 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact173 : ¬(LocallyConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic45 _ _ _ _ fact168 fact147 fact170 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact174 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic24 _ _ _ fact168 fact146 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact175 : ¬(LocallyPathConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic20 _ _ _ fact174 fact166 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact176 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic46 _ _ _ _ fact146 fact170 fact154 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)) (h3 := h3))
theorem fact177 : ¬(PerfectlyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic0 _ _ fact159 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact178 : ¬(RegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogic27 _ _ _ fact152 fact155 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact179 : T0Space TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact168 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact180 : ¬(TotallyDisconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ _ fact164 fact166 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact181 : ¬(TotallySeparatedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact182 : ¬(T25Space TopologyByExample.DispersionCantorChain) :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact183 : ¬(ZeroDimensionalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ _ fact164 fact171 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact184 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h321 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h321
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h321
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
theorem fact185 : ¬(AlexandrovDiscrete (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact186 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h324 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h324
  have h325 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h324
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h325
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h324
    let h_infinite := h325
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
theorem fact187 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact188 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact189 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact188 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact190 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact186 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact191 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
theorem fact192 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact191 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact193 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact187 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact194 : TopologyByExample.CountablyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact193 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact195 : TopologyByExample.CountablyMetacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact194 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact196 : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic19 _ _ fact186 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact197 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h345 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h345
  have h346 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h345
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h346
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h345
    let h_infinite := h346
    exact (TopologyByExample.FortSpaces.not_finite))
theorem fact198 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
theorem fact199 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact198 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact200 : T0Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact199 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact201 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ _ fact192 fact200 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact202 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact186 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact203 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic16 _ _ _ fact202 fact196 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact204 : ¬(LocallyConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic16 _ _ _ fact191 fact185 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact205 : ¬(LocallyPathConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact204 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact206 : NormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ _ fact187 fact198 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact207 : ParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact187 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact208 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ _ fact193 fact184 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact209 : RegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact192 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact210 : ¬(Subsingleton (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact211 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ _ fact202 fact199 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact212 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact211 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact213 : TotallySeparatedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic29 _ _ _ fact191 fact200 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact214 : T25Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic24 _ _ _ fact200 fact209 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact215 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
theorem fact216 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h381 : Nonempty TopologyByExample.Gao.Space := inferInstance
  propLogic1 _ _ fact215 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
theorem fact217 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_biconnected
theorem fact218 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
theorem fact219 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact218 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact220 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact219 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact221 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact220 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact222 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
theorem fact223 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact222 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact224 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
theorem fact225 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic9 _ _ _ fact223 fact224 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact226 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact224 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact227 : ¬(CompletelyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic15 _ _ _ fact222 fact226 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact228 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact222 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact229 : ¬(IndiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact224 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact230 : ¬(CompletelyRegularSpace TopologyByExample.Gao.Space) :=
  propLogic15 _ _ _ fact228 fact229 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Gao.Space)))
theorem fact231 : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := inferInstance
theorem fact232 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact231 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact233 : PreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact232 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact234 : Countable TopologyByExample.Gao.Space := inferInstance
theorem fact235 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_fullyT4Space
theorem fact236 : ¬(DiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact235 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Gao.Space)))
theorem fact237 : ¬(Subsingleton TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Gao.Space)))
theorem fact238 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Gao.Space) :=
  propLogic11 _ _ _ fact228 fact237 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.Gao.Space)))
theorem fact239 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact224 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact240 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact218 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact241 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact234 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact242 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic27 _ _ _ fact241 fact240 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact243 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact242 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact244 : NormalSpace TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact231 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.Gao.Space)))
theorem fact245 : ¬(ParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact246 : ¬(PerfectlyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact247 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
theorem fact248 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.Gao.Space)))
theorem fact249 : ¬(RegularSpace TopologyByExample.Gao.Space) :=
  propLogic16 _ _ _ fact248 fact219 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact250 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.Gao.Space)))
theorem fact251 : T0Space TopologyByExample.Gao.Space := inferInstance
theorem fact252 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic7 _ _ _ fact234 fact240 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact253 : ¬(TotallyDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic27 _ _ _ fact223 fact236 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Gao.Space)))
theorem fact254 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic6 _ _ _ fact232 fact237 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.Gao.Space)))
theorem fact255 : ¬(TotallySeparatedSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact242 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact256 : ¬(T25Space TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact242 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact257 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic7 _ _ _ fact223 fact224 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact258 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
theorem fact259 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact258 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
theorem fact260 : T25Space TopologyByExample.HalfDisc :=
  propLogic4 _ _ fact259 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
theorem fact261 : T2Space TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact260 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
theorem fact262 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
theorem fact263 : TopologyByExample.ArcConnectedSpace TopologyByExample.HalfDisc :=
  propLogic22 _ _ _ fact261 fact262 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact264 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
theorem fact265 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
theorem fact266 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic9 _ _ _ fact262 fact265 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact267 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
theorem fact268 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact264 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
theorem fact269 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact268 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
theorem fact270 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
theorem fact271 : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact270 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
theorem fact272 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact271 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact273 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact272 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
theorem fact274 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
theorem fact275 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic28 _ _ _ fact274 fact267 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
theorem fact276 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact275 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
theorem fact277 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact271 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact278 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact262 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact279 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.countablyMetacompactSpace
theorem fact280 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HalfDisc) :=
  propLogic28 _ _ _ fact274 fact267 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
theorem fact281 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact272 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
theorem fact282 : T1Space TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact261 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HalfDisc)))
theorem fact283 : TopologyByExample.HasClosedPoint TopologyByExample.HalfDisc :=
  have _h484 : Nonempty TopologyByExample.HalfDisc := inferInstance
  propLogic3 _ _ fact282 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HalfDisc)))
theorem fact284 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.locallyArcConnectedSpace
theorem fact285 : LocallyPathConnectedSpace TopologyByExample.HalfDisc :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact286 : LocallyConnectedSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact285 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact287 : ¬(ParacompactSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact280 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HalfDisc)))
theorem fact288 : ¬(PerfectlyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact280 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HalfDisc)))
theorem fact289 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HalfDisc) :=
  propLogic5 _ _ _ fact262 fact265 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact290 : T0Space TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact282 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
theorem fact291 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic7 _ _ _ fact278 fact281 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
theorem fact292 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic8 _ _ _ fact285 fact281 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
theorem fact293 : ¬(TotallySeparatedSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact291 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HalfDisc)))
theorem fact294 : ¬(ZeroDimensionalSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact295 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
theorem fact296 : PreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact295 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact297 : T2Space TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.t2Space
theorem fact298 : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
theorem fact299 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic22 _ _ _ fact297 fact298 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact300 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic47 _ _ _ _ fact296 fact299 fact297 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact301 : T1Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact297 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact302 : LocallyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact298 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact303 : ¬(Subsingleton TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_subsingleton
theorem fact304 : ¬(PreirreducibleSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic25 _ _ _ fact297 fact303 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact305 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic48 _ _ _ _ fact301 fact302 fact304 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact306 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
theorem fact307 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact308 : ¬(SigmaCompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic16 _ _ _ fact297 fact307 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact309 : ¬(CompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact308 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact310 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact311 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic0 _ _ fact310 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact312 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact311 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact313 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact312 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact314 : TopologyByExample.PseudocompactSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact295 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact315 : ¬(CountablyCompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact310 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact316 : ¬(∀ s : Set TopologyByExample.HewittCondensedRudinArc, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic20 _ _ _ fact301 fact315 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.HewittCondensedRudinArc)) (h2 := h2))
theorem fact317 : ¬(NormalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic16 _ _ _ fact314 fact316 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact318 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact317 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact319 : T0Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact301 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact320 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic11 _ _ _ fact295 fact303 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact321 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic25 _ _ _ fact319 fact320 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact322 : ¬(DiscreteTopology TopologyByExample.HewittCondensedRudinArc) :=
  propLogic14 _ _ _ fact296 fact303 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact323 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedRudinArc :=
  have _h553 : Nonempty TopologyByExample.HewittCondensedRudinArc := inferInstance
  propLogic3 _ _ fact301 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact324 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedRudinArc) :=
  propLogic0 _ _ fact305 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact325 : ¬(ParacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic0 _ _ fact310 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact326 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic13 _ _ _ fact296 fact298 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact327 : RegularSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.regularSpace
theorem fact328 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic7 _ _ _ fact296 fact303 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact329 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic9 _ _ _ fact301 fact328 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact330 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic8 _ _ _ fact298 fact322 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact331 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic0 _ _ fact320 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact332 : T25Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic24 _ _ _ fact319 fact327 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact333 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic6 _ _ _ fact319 fact331 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact334 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
theorem fact335 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact334 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact336 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact335 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
theorem fact337 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact338 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact337 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact339 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact338 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact340 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact339 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact341 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact342 : T2Space TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact341 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
theorem fact343 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
theorem fact344 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact345 : SigmaCompactSpace TopologyByExample.IrregularLattice :=
  propLogic24 _ _ _ fact343 fact344 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.IrregularLattice)))
theorem fact346 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact341 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact347 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact338 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact348 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact347 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact349 : ¬(NormalSpace TopologyByExample.IrregularLattice) :=
  propLogic49 _ _ _ _ _ fact342 fact345 fact346 fact348 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.IrregularLattice)))
theorem fact350 : ¬(CompletelyNormalSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact349 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.IrregularLattice)))
theorem fact351 : Countable TopologyByExample.IrregularLattice :=
  propLogic22 _ _ _ fact343 fact344 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.IrregularLattice)))
theorem fact352 : TopologyByExample.MetacompactSpace TopologyByExample.IrregularLattice :=
  propLogic23 _ _ _ fact345 fact342 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact353 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact352 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact354 : LindelofSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact343 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrregularLattice)))
theorem fact355 : ¬(ParacompactSpace TopologyByExample.IrregularLattice) :=
  propLogic50 _ _ _ _ fact342 fact344 fact348 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.IrregularLattice)))
theorem fact356 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.IrregularLattice) :=
  propLogic11 _ _ _ fact354 fact355 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact357 : ¬(DiscreteTopology TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact339 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact358 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact341 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.IrregularLattice)))
theorem fact359 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic16 _ _ _ fact344 fact357 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact360 : ¬(LocallyConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic16 _ _ _ fact346 fact357 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact361 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact346 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact362 : ¬(LocallyPathConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic20 _ _ _ fact361 fact357 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact363 : ¬(PerfectlyNormalSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact350 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrregularLattice)))
theorem fact364 : T0Space TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact344 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact365 : T1Space TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact342 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
theorem fact366 : T25Space TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact341 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.IrregularLattice)))
theorem fact367 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterKuratowskiFan := TopologyByExample.DispersionExamples.knasterKuratowski_hasDispersionPoint
theorem fact368 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic3 _ _ fact367 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact369 : ¬(LocallyConnectedSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_locallyConnectedSpace
theorem fact370 : ¬(DiscreteTopology TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact369 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact371 : ¬(Subsingleton TopologyByExample.KnasterKuratowskiFan) :=
  propLogic0 _ _ fact370 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact372 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic11 _ _ _ fact368 fact371 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact373 : ¬(SigmaCompactSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_sigmaCompactSpace
theorem fact374 : ¬(CompactSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact373 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact375 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_isCompletelyMetrizableSpace
theorem fact376 : TopologicalSpace.MetrizableSpace TopologyByExample.KnasterKuratowskiFan := inferInstance
theorem fact377 : PerfectlyNormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact376 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact378 : CompletelyNormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic3 _ _ fact377 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact379 : ParacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact376 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact380 : T2Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact376 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact381 : NormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic23 _ _ _ fact379 fact380 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact382 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterKuratowskiFan := TopologyByExample.KnasterKuratowskiFan.totallyPathDisconnectedSpace
theorem fact383 : T1Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic3 _ _ fact382 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact384 : R0Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic3 _ _ fact383 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact385 : CompletelyRegularSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic23 _ _ _ fact381 fact384 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact386 : PreconnectedSpace TopologyByExample.KnasterKuratowskiFan := TopologyByExample.KnasterKuratowskiFan.preconnectedSpace
theorem fact387 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic3 _ _ fact377 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact388 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic3 _ _ fact387 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact389 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.KnasterKuratowskiFan) :=
  propLogic5 _ _ _ fact386 fact369 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact390 : TopologyByExample.SubmetrizableSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact376 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact391 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic3 _ _ fact390 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact392 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterKuratowskiFan :=
  have _h666 : Nonempty TopologyByExample.KnasterKuratowskiFan := inferInstance
  propLogic3 _ _ fact383 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact393 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic0 _ _ fact369 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact394 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact393 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact395 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic8 _ _ _ fact367 fact374 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact396 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic46 _ _ _ _ fact367 fact393 fact395 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterKuratowskiFan)) (h3 := h3))
theorem fact397 : RegularSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact376 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact398 : SecondCountableTopology TopologyByExample.KnasterKuratowskiFan := inferInstance
theorem fact399 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic11 _ _ _ fact398 fact373 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact400 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic5 _ _ _ fact381 fact395 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact401 : T0Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic3 _ _ fact383 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact402 : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic7 _ _ _ fact386 fact370 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact403 : ¬(TotallySeparatedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic0 _ _ fact402 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact404 : T25Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact391 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact405 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic27 _ _ _ fact376 fact375 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact406 : ¬(ZeroDimensionalSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic36 _ _ _ _ fact398 fact383 fact389 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact407 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact408 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h697 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h696 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic3 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact407 h697
    exact h696
theorem fact409 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact408 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact410 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h702 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h701 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic4 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact407 h702
    exact h701
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact411 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h703 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h700 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic4 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact410 h703
    exact h700
theorem fact412 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact408 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact413 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic23 _ _ _ fact411 fact412 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact414 : BaireSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic23 _ _ _ fact409 fact413 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact415 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact416 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact415 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact417 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact418 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact419 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact418 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact420 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic48 _ _ _ _ fact416 fact417 fact419 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact421 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h715 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h714 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic3 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact410 h715
    exact h714
theorem fact422 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic23 _ _ _ fact413 fact412 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact423 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact424 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact409 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact425 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact424 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact426 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact418 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact427 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic7 _ _ _ fact408 fact426 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact428 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact427 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact429 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
theorem fact430 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact416 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact431 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ _ fact422 fact430 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact432 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h733 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  propLogic3 _ _ fact416 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact433 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact420 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact434 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact420 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact435 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic42 _ _ _ _ fact423 fact416 fact434 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact436 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact418 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact437 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact408 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact438 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact437 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact439 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact421 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact440 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic27 _ _ _ fact438 fact436 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact441 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic7 _ _ _ fact423 fact428 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact442 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic24 _ _ _ fact430 fact413 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact443 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_biconnectedSpace
theorem fact444 : ¬(CompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_compactSpace
theorem fact445 : LocallyConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.locallyConnectedSpace
theorem fact446 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_locallyPathConnectedSpace
theorem fact447 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic9 _ _ _ fact445 fact446 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact448 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_completelyNormalSpace
theorem fact449 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.ultraconnectedSpace
theorem fact450 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic3 _ _ fact449 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact451 : ¬(IndiscreteTopology TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic0 _ _ fact444 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact452 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic15 _ _ _ fact450 fact451 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact453 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic3 _ _ fact449 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact454 : PreconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic3 _ _ fact453 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact455 : CountablyCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.countablyCompactSpace
theorem fact456 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic4 _ _ fact455 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact457 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic3 _ _ fact456 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact458 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic7 _ _ _ fact445 fact446 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact459 : ¬(DiscreteTopology TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact458 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact460 : ¬(Subsingleton TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic0 _ _ fact443 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact461 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic11 _ _ _ fact450 fact460 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact462 : ¬(TopologyByExample.HasClosedPoint TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic20 _ _ _ fact449 fact444 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact463 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic0 _ _ fact448 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact464 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact463 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact465 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic8 _ _ _ fact455 fact444 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact466 : ¬(R0Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic20 _ _ _ fact449 fact451 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact467 : ¬(RegularSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic0 _ _ fact466 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact468 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.scatteredSpace
theorem fact469 : T0Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.t0Space
theorem fact470 : ¬(T1Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  have _h792 : Nonempty TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.nonempty
  propLogic0 _ _ fact462 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact471 : ¬(T2Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic0 _ _ fact470 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact472 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic0 _ _ fact470 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact473 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic6 _ _ _ fact453 fact460 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact474 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic0 _ _ fact461 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact475 : ¬(T25Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic0 _ _ fact471 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact476 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_biconnectedSpace
theorem fact477 : ¬(CompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_compactSpace
theorem fact478 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_completelyNormalSpace
theorem fact479 : ¬(RegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_regularSpace
theorem fact480 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact479 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact481 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.ultraconnectedSpace
theorem fact482 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic3 _ _ fact481 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact483 : PreconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic3 _ _ fact482 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact484 : CountablyCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.countablyCompactSpace
theorem fact485 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic4 _ _ fact484 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact486 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic3 _ _ fact485 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact487 : LocallyConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.locallyConnectedSpace
theorem fact488 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_locallyPathConnectedSpace
theorem fact489 : NormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic3 _ _ fact481 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact490 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic8 _ _ _ fact484 fact477 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact491 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic0 _ _ fact478 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact492 : ¬(T0Space TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_t0Space
theorem fact493 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact492 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact494 : ¬(T1Space TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic0 _ _ fact492 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact495 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic0 _ _ fact494 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact496 : TopologyByExample.HasDispersionPoint TopologyByExample.RoyLattice.Space := TopologyByExample.RoyLattice.hasDispersionPoint
theorem fact497 : TopologyByExample.BiconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic3 _ _ fact496 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact498 : Countable TopologyByExample.RoyLattice.Space := inferInstance
theorem fact499 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RoyLattice.Space) := TopologyByExample.RoyLattice.not_hasIsolatedPoint
theorem fact500 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RoyLattice.Space) :=
  propLogic51 _ _ _ fact499 fact496 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-dispersion-point» (X := (TopologyByExample.RoyLattice.Space)) (h2 := h2))
theorem fact501 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RoyLattice.Space) :=
  propLogic9 _ _ _ fact498 fact500 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact502 : SigmaCompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic4 _ _ fact498 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact503 : T25Space TopologyByExample.RoyLattice.Space := inferInstance
theorem fact504 : T2Space TopologyByExample.RoyLattice.Space :=
  propLogic3 _ _ fact503 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact505 : ¬(Subsingleton TopologyByExample.RoyLattice.Space) :=
  have _h839 : Nonempty TopologyByExample.RoyLattice.Space := inferInstance
  propLogic0 _ _ fact499 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact506 : ¬(NormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic52 _ _ _ _ _ fact502 fact504 fact497 fact505 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-normal-biconnected-implies-subsingleton» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact507 : ¬(CompletelyNormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact506 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact508 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RoyLattice.Space) := TopologyByExample.RoyLattice.not_semiregular
theorem fact509 : ¬(RegularSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact508 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact510 : ¬(CompletelyRegularSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact509 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact511 : PreconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic4 _ _ fact497 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact512 : TopologyByExample.MetacompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic23 _ _ _ fact502 fact504 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact513 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic3 _ _ fact512 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact514 : ¬(DiscreteTopology TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact500 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact515 : TopologyByExample.StronglyConnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic13 _ _ _ fact511 fact498 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact516 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RoyLattice.Space) :=
  propLogic11 _ _ _ fact515 fact505 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact517 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact509 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact518 : ¬(ParacompactSpace TopologyByExample.RoyLattice.Space) :=
  propLogic16 _ _ _ fact504 fact506 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact519 : ¬(PerfectlyNormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic0 _ _ fact507 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact520 : T1Space TopologyByExample.RoyLattice.Space :=
  propLogic3 _ _ fact504 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact521 : T0Space TopologyByExample.RoyLattice.Space :=
  propLogic3 _ _ fact520 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact522 : ¬(TotallyDisconnectedSpace TopologyByExample.RoyLattice.Space) :=
  propLogic7 _ _ _ fact511 fact514 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact523 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic13 _ _ _ fact497 fact504 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact524 : ¬(TotallySeparatedSpace TopologyByExample.RoyLattice.Space) :=
  propLogic0 _ _ fact522 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact525 : ¬(ZeroDimensionalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic0 _ _ fact510 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact526 : TopologyByExample.ArcConnectedSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.arcConnectedSpace
theorem fact527 : CompactSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.compactSpace
theorem fact528 : TopologyByExample.PathPreconnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic4 _ _ fact526 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact529 : PreconnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic3 _ _ fact528 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact530 : CountablyCompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic4 _ _ fact527 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact531 : TopologyByExample.CountablyParacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic4 _ _ fact530 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact532 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic3 _ _ fact531 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact533 : TopologyByExample.HasClosedPoint TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.hasClosedPoint
theorem fact534 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SierpinskiCircle) := TopologyByExample.SierpinskiCircle.not_locallyArcConnectedSpace
theorem fact535 : LocallyPathConnectedSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.locallyPathConnectedSpace
theorem fact536 : LocallyConnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic3 _ _ fact535 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact537 : ParacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic4 _ _ fact527 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact538 : T0Space TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.t0Space
theorem fact539 : ¬(T1Space TopologyByExample.SierpinskiCircle) := TopologyByExample.SierpinskiCircle.not_t1Space
theorem fact540 : TotallySeparatedSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.totallySeparatedSpace
theorem fact541 : T2Space TopologyByExample.SolomonScattered :=
  propLogic3 _ _ fact540 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SolomonScattered)))
theorem fact542 : ¬(NormalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_normalSpace
theorem fact543 : ¬(CompactSpace TopologyByExample.SolomonScattered) :=
  propLogic25 _ _ _ fact541 fact542 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact544 : TopologyByExample.ScatteredSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.scatteredSpace
theorem fact545 : ¬(ZeroDimensionalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_zeroDimensionalSpace
theorem fact546 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic11 _ _ _ fact544 fact545 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact547 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact546 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.SolomonScattered)))
theorem fact548 : ¬(CompletelyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact542 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact549 : CompletelyRegularSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.completelyRegularSpace
theorem fact550 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_countablyMetacompactSpace
theorem fact551 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic0 _ _ fact550 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact552 : ¬(DiscreteTopology TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact545 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact553 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SolomonScattered :=
  propLogic3 _ _ fact540 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.SolomonScattered)))
theorem fact554 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic16 _ _ _ fact544 fact552 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact555 : TotallyDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic3 _ _ fact540 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact556 : ¬(LocallyConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic16 _ _ _ fact555 fact552 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact557 : ¬(LocallyPathConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic0 _ _ fact556 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SolomonScattered)))
theorem fact558 : ¬(ParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic0 _ _ fact551 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact559 : ¬(PerfectlyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic0 _ _ fact548 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact560 : RegularSpace TopologyByExample.SolomonScattered :=
  propLogic4 _ _ fact549 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SolomonScattered)))
theorem fact561 : T0Space TopologyByExample.SolomonScattered :=
  propLogic4 _ _ fact544 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SolomonScattered)))
theorem fact562 : T1Space TopologyByExample.SolomonScattered :=
  propLogic3 _ _ fact541 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SolomonScattered)))
theorem fact563 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic4 _ _ fact555 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact564 : T25Space TopologyByExample.SolomonScattered :=
  propLogic4 _ _ fact540 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.SolomonScattered)))
theorem fact565 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact566 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
theorem fact567 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h931 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  propLogic0 _ _ fact566 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem fact568 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic14 _ _ _ fact565 fact567 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact569 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact570 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact571 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact570 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact572 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact571 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact573 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact572 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact574 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact571 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact575 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact576 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic23 _ _ _ fact574 fact575 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact577 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact578 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact577 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact579 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact580 : TopologyByExample.CountablyParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact579 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact581 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact580 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact582 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact583 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact582 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact584 : TopologyByExample.SubmetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact571 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact585 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact584 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.WarsawCircle)))
theorem fact586 : T2Space TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact571 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact587 : T1Space TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact586 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
theorem fact588 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h965 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  propLogic3 _ _ fact587 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact589 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogic0 _ _ fact568 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact590 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic0 _ _ fact582 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact591 : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact590 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact592 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact590 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact593 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ _ fact569 fact586 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact594 : ParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact595 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact565 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact596 : R0Space TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact574 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.WarsawCircle)))
theorem fact597 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogic5 _ _ _ fact565 fact567 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact598 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ _ fact576 fact591 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact599 : T0Space TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact587 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact600 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ _ fact578 fact583 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact601 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ _ fact595 fact567 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact602 : ¬(TotallySeparatedSpace TopologyByExample.WarsawCircle) :=
  propLogic0 _ _ fact600 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact603 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic8 _ _ _ fact596 fact591 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact604 : T25Space TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact585 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.WarsawCircle)))
theorem fact605 : ¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ _ fact578 fact591 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared02
