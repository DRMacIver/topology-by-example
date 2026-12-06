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
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.HewittTelophase
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.KModifiedHewittCorkscrew
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.Mysior
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.ScatteredDoubleSolomon
public import TopologyByExample.Spaces.SolomonFamilies
public import TopologyByExample.Spaces.SolomonScattered
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactParacompactProfiles
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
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
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MysiorMetacompact
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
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
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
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
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared base-space witness facts (shard 00).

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
theorem fact0 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact1 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact2 : Countable TopologyByExample.Appert := inferInstance
theorem fact3 : Cardinal.mk TopologyByExample.Appert < Cardinal.continuum :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Appert)))
theorem fact4 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact5 : T2Space TopologyByExample.Appert :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact6 : T1Space TopologyByExample.Appert :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact7 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact8 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact9 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic2 _ _ _ _ fact1 fact6 fact8 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact10 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact11 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic3 _ _ _ fact1 fact6 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact12 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic4 _ _ _ fact11 fact8 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact13 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact12 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact14 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert) :=
  propLogic5 _ _ fact13 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact15 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Appert) :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Appert)))
theorem fact16 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact17 : NormalSpace TopologyByExample.Appert :=
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact18 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact19 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact20 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic7 _ _ _ _ _ fact17 fact5 fact18 fact19 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact21 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact22 : ¬(PreconnectedSpace TopologyByExample.Appert) :=
  propLogic8 _ _ _ fact19 fact8 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact23 : TopologyByExample.MetacompactSpace TopologyByExample.Appert :=
  propLogic9 _ _ _ fact18 fact5 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Appert)))
theorem fact24 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Appert)))
theorem fact25 : PerfectlyNormalSpace TopologyByExample.Appert :=
  propLogic10 _ _ _ _ fact2 fact6 fact17 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact26 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem fact27 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Appert)))
theorem fact28 : LindelofSpace TopologyByExample.Appert :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.Appert)))
theorem fact29 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact30 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Appert) :=
  propLogic11 _ _ _ fact29 fact8 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact31 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic11 _ _ _ fact19 fact8 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact32 : ¬(LocallyPathConnectedSpace TopologyByExample.Appert) :=
  propLogic5 _ _ fact31 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact33 : ParacompactSpace TopologyByExample.Appert :=
  propLogic12 _ _ _ fact28 fact26 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.Appert)))
theorem fact34 : RegularSpace TopologyByExample.Appert :=
  propLogic6 _ _ fact21 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact35 : ¬(SecondCountableTopology TopologyByExample.Appert) :=
  propLogic5 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact36 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Appert) :=
  propLogic5 _ _ fact22 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.Appert)))
theorem fact37 : T0Space TopologyByExample.Appert :=
  propLogic6 _ _ fact29 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact38 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Appert :=
  propLogic6 _ _ fact19 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Appert)))
theorem fact39 : T25Space TopologyByExample.Appert :=
  propLogic6 _ _ fact4 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Appert)))
theorem fact40 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.totallyPathDisconnectedSpace
theorem fact41 : ¬(ParacompactSpace TopologyByExample.BingHBernsteinSpace) := TopologyByExample.BingHBernsteinSpace.not_paracompactSpace
theorem fact42 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact43 : ¬(DiscreteTopology TopologyByExample.BingHBernsteinSpace) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact44 : ¬(Subsingleton TopologyByExample.BingHBernsteinSpace) :=
  propLogic5 _ _ fact43 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact45 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic13 _ _ _ fact40 fact44 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact46 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact47 : ¬(CompactSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact48 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact49 : PerfectlyNormalSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.perfectlyNormalSpace
theorem fact50 : CompletelyNormalSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact51 : NormalSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic6 _ _ fact50 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact52 : R0Space TopologyByExample.BingHBernsteinSpace :=
  propLogic6 _ _ fact49 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact53 : CompletelyRegularSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic9 _ _ _ fact51 fact52 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact54 : PreconnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.preconnectedSpace
theorem fact55 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact56 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact57 : T2Space TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.t2Space
theorem fact58 : T1Space TopologyByExample.BingHBernsteinSpace :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact59 : T0Space TopologyByExample.BingHBernsteinSpace :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact60 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ _ fact53 fact59 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact61 : TopologyByExample.HasClosedPoint TopologyByExample.BingHBernsteinSpace :=
  have _h104 : Nonempty TopologyByExample.BingHBernsteinSpace := inferInstance
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact62 : LocallyConnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.locallyConnectedSpace
theorem fact63 : ¬(LocallyPathConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic4 _ _ _ fact40 fact43 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact64 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BingHBernsteinSpace) :=
  propLogic14 _ _ _ fact62 fact63 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact65 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic1 _ _ fact63 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact66 : RegularSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic6 _ _ fact53 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact67 : ¬(TotallyDisconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic15 _ _ _ fact54 fact43 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact68 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic14 _ _ _ fact58 fact67 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact69 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic16 _ _ _ fact61 fact47 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact70 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic17 _ _ _ fact51 fact69 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact71 : ¬(TotallySeparatedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic5 _ _ fact67 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact72 : T25Space TopologyByExample.BingHBernsteinSpace :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact73 : ¬(ZeroDimensionalSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic15 _ _ _ fact62 fact41 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact74 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h130 : Countable ℕ := inferInstance
  let : Countable ℕ := h130
  have h131 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h131
  (by
    let X := ℕ
    let h_countable := h130
    let h_infinite := h131
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact75 : ¬(TopologyByExample.ArcConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact76 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℕ)) :=
  have h134 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h134
  (by
    let X := ℕ
    let h_infinite := h134
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact77 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact78 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h139 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h139
  (by
    let X := ℕ
    let h_infinite := h139
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact79 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact78 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact80 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (CofiniteTopology ℕ)))
theorem fact81 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h146 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h146
  (by
    let X := ℕ
    let h_infinite := h146
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact82 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact81 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact83 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact74 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact84 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic14 _ _ _ fact82 fact83 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact85 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact86 : ¬(IndiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact87 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic13 _ _ _ fact82 fact86 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (CofiniteTopology ℕ)))
theorem fact88 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h157 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h157
  (by
    let X := ℕ
    let h_infinite := h157
    exact (inferInstance))
theorem fact89 : Countable (CofiniteTopology ℕ) :=
  have h159 : Countable ℕ := inferInstance
  let : Countable ℕ := h159
  (by
    let X := ℕ
    let h_countable := h159
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact90 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact91 : TopologyByExample.MetacompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ _ fact89 fact90 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (CofiniteTopology ℕ)))
theorem fact92 : TopologyByExample.CountablyMetacompactSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (CofiniteTopology ℕ)))
theorem fact93 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (CofiniteTopology ℕ)))
theorem fact94 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact78 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact95 : ¬(TopologyByExample.FunctionallyHausdorffSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact94 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact96 : TopologyByExample.HasClosedPoint (CofiniteTopology ℕ) :=
  have h173 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h173
  have _h172 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h173
    exact (inferInstance))
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact97 : ¬(TopologyByExample.HasDispersionPoint (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact76 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (CofiniteTopology ℕ)))
theorem fact98 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h178 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h178
  (by
    let X := ℕ
    let h_infinite := h178
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact99 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic17 _ _ _ fact88 fact74 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact100 : ¬(TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact101 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact102 : ParacompactSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact77 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact103 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact85 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact104 : T0Space (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact105 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic18 _ _ _ fact104 fact94 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact106 : ¬(Subsingleton (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact76 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℕ)))
theorem fact107 : ¬(TopologyByExample.ScatteredSpace (CofiniteTopology ℕ)) :=
  propLogic19 _ _ _ fact98 fact106 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (CofiniteTopology ℕ)) (h2 := h2))
theorem fact108 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic15 _ _ _ fact88 fact106 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (CofiniteTopology ℕ)))
theorem fact109 : TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℕ) :=
  propLogic20 _ _ _ fact89 fact90 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact110 : ¬(TotallySeparatedSpace (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact78 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact111 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  propLogic21 _ _ _ fact104 fact110 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℕ)))
theorem fact112 : Finite Bool :=
  have h206 : Finite Bool := inferInstance
  let : Finite Bool := h206
  (by
    let X := Bool
    let h_finite := h206
    exact (inferInstance))
theorem fact113 : CompactSpace Bool :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact114 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact115 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact116 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact117 : PerfectlyNormalSpace Bool :=
  propLogic6 _ _ fact116 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Bool)))
theorem fact118 : CompletelyNormalSpace Bool :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Bool)))
theorem fact119 : ZeroDimensionalSpace Bool :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact120 : CompletelyRegularSpace Bool :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact121 : ¬(Subsingleton Bool) :=
  have h223 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h223
  (by
    let X := Bool
    let h_nontrivial := h223
    exact (not_subsingleton X))
theorem fact122 : ¬(PreconnectedSpace Bool) :=
  propLogic18 _ _ _ fact114 fact121 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact123 : Countable Bool :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact124 : TopologyByExample.FullyT4Space Bool :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact125 : TopologyByExample.CountablyParacompactSpace Bool :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (Bool)))
theorem fact126 : TopologyByExample.CountablyMetacompactSpace Bool :=
  propLogic0 _ _ fact125 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Bool)))
theorem fact127 : ExtremallyDisconnected Bool :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Bool)))
theorem fact128 : SecondCountableTopology Bool :=
  propLogic6 _ _ fact112 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
theorem fact129 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact130 : TopologyByExample.ScatteredSpace Bool :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact131 : T0Space Bool :=
  propLogic6 _ _ fact130 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact132 : TopologyByExample.FunctionallyHausdorffSpace Bool :=
  propLogic3 _ _ _ fact120 fact131 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (Bool)))
theorem fact133 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic5 _ _ fact122 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
theorem fact134 : ¬(PreirreducibleSpace Bool) :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Bool)))
theorem fact135 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact136 : LocallyConnectedSpace Bool :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact137 : LocallyPathConnectedSpace Bool :=
  propLogic6 _ _ fact135 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact138 : NormalSpace Bool :=
  propLogic6 _ _ fact124 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact139 : ParacompactSpace Bool :=
  propLogic6 _ _ fact116 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (Bool)))
theorem fact140 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic5 _ _ fact122 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact141 : RegularSpace Bool :=
  propLogic6 _ _ fact116 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact142 : T2Space Bool :=
  propLogic6 _ _ fact116 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact143 : T1Space Bool :=
  propLogic0 _ _ fact142 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact144 : TotallySeparatedSpace Bool :=
  propLogic22 _ _ _ fact119 fact131 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Bool)))
theorem fact145 : TotallyDisconnectedSpace Bool :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Bool)))
theorem fact146 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic20 _ _ _ fact123 fact143 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Bool)))
theorem fact147 : ¬(TopologyByExample.UltraconnectedSpace Bool) :=
  propLogic5 _ _ fact140 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Bool)))
theorem fact148 : T25Space Bool :=
  propLogic12 _ _ _ fact131 fact141 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (Bool)))
theorem fact149 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTelophase) := TopologyByExample.HewittTelophase.not_arcConnectedSpace
theorem fact150 : ¬(ParacompactSpace TopologyByExample.HewittTelophase) := TopologyByExample.CompactParacompactProfiles.hewittTelophase_not_paracompactSpace
theorem fact151 : ¬(CompactSpace TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittTelophase)))
theorem fact152 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.HewittTelophase)))
theorem fact153 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact152 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittTelophase)))
theorem fact154 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.stronglyConnectedSpace
theorem fact155 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.locallyArcConnectedSpace
theorem fact156 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic16 _ _ _ fact155 fact149 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact157 : ¬(NormalSpace TopologyByExample.HewittTelophase) :=
  propLogic14 _ _ _ fact154 fact156 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTelophase)))
theorem fact158 : ¬(CompletelyNormalSpace TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTelophase)))
theorem fact159 : ¬(IndiscreteTopology TopologyByExample.HewittTelophase) :=
  propLogic11 _ _ _ fact155 fact149 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact160 : ¬(CompletelyRegularSpace TopologyByExample.HewittTelophase) :=
  propLogic13 _ _ _ fact154 fact159 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact161 : PreconnectedSpace TopologyByExample.HewittTelophase :=
  propLogic0 _ _ fact154 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact162 : ¬(DiscreteTopology TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact152 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HewittTelophase)))
theorem fact163 : ¬(Subsingleton TopologyByExample.HewittTelophase) :=
  propLogic5 _ _ fact149 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact164 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTelophase) :=
  propLogic18 _ _ _ fact154 fact163 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTelophase)))
theorem fact165 : T1Space TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.t1Space
theorem fact166 : TopologyByExample.HasClosedPoint TopologyByExample.HewittTelophase :=
  have _h302 : Nonempty TopologyByExample.HewittTelophase := inferInstance
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTelophase)))
theorem fact167 : LocallyPathConnectedSpace TopologyByExample.HewittTelophase :=
  propLogic6 _ _ fact155 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact168 : LocallyConnectedSpace TopologyByExample.HewittTelophase :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact169 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTelophase :=
  propLogic20 _ _ _ fact161 fact167 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact170 : ¬(PerfectlyNormalSpace TopologyByExample.HewittTelophase) :=
  propLogic5 _ _ fact158 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittTelophase)))
theorem fact171 : ¬(RegularSpace TopologyByExample.HewittTelophase) :=
  propLogic23 _ _ _ _ fact169 fact155 fact149 (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact172 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic15 _ _ _ fact161 fact163 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTelophase)))
theorem fact173 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTelophase) :=
  propLogic14 _ _ _ fact165 fact172 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTelophase)))
theorem fact174 : T0Space TopologyByExample.HewittTelophase :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTelophase)))
theorem fact175 : ¬(T2Space TopologyByExample.HewittTelophase) :=
  propLogic24 _ _ _ _ fact161 fact155 fact149 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact176 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic16 _ _ _ fact167 fact162 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact177 : ¬(TotallySeparatedSpace TopologyByExample.HewittTelophase) :=
  propLogic5 _ _ fact175 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittTelophase)))
theorem fact178 : ¬(T25Space TopologyByExample.HewittTelophase) :=
  propLogic5 _ _ fact175 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittTelophase)))
theorem fact179 : ¬(ZeroDimensionalSpace TopologyByExample.HewittTelophase) :=
  propLogic15 _ _ _ fact161 fact159 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact180 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.totallyPathDisconnectedSpace
theorem fact181 : ¬(Subsingleton TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_subsingleton
theorem fact182 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic13 _ _ _ fact180 fact181 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact183 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact182 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact184 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_countablyMetacompactSpace
theorem fact185 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact184 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact186 : ¬(CountablyCompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact187 : ¬(CompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact186 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact188 : LocallyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.locallyConnectedSpace
theorem fact189 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.stronglyConnectedSpace
theorem fact190 : PreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact191 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic17 _ _ _ fact190 fact182 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact192 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic14 _ _ _ fact188 fact191 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact193 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact182 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact194 : ¬(NormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic14 _ _ _ fact189 fact193 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact195 : ¬(CompletelyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact194 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact196 : T1Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact197 : T0Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact198 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic18 _ _ _ fact189 fact181 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact199 : ¬(CompletelyRegularSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic8 _ _ _ fact197 fact198 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact200 : ¬(DiscreteTopology TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic25 _ _ _ fact190 fact181 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact201 : TopologyByExample.HasClosedPoint TopologyByExample.HewittTPDRudinBernstein.Space :=
  have _h363 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := inferInstance
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact202 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic14 _ _ _ fact188 fact182 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact203 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact204 : ¬(PerfectlyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact185 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact205 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact206 : ¬(ParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact185 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact207 : RegularSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.regularSpace
theorem fact208 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic15 _ _ _ fact190 fact181 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact209 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic14 _ _ _ fact196 fact208 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact210 : T25Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic12 _ _ _ fact197 fact207 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact211 : T2Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact210 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact212 : ¬(TotallySeparatedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact198 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact213 : ¬(ZeroDimensionalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic21 _ _ _ fact197 fact212 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact214 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact215 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h389 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h389
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h389
    exact (not_subsingleton X))
theorem fact216 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic18 _ _ _ fact214 fact215 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact217 : Cardinal.mk (WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (WithTopology Bool ⊤)))
theorem fact218 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact219 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact220 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact219 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact221 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic16 _ _ _ fact220 fact216 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact222 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact223 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact222 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact224 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact219 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact225 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact226 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact219 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact227 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact226 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact228 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact229 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact218 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact230 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact231 : TopologyByExample.CountablyMetacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact230 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology Bool ⊤)))
theorem fact232 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic14 _ _ _ fact219 fact215 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact233 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact234 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact233 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact235 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic18 _ _ _ fact234 fact215 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact236 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact219 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact237 : ¬(TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic4 _ _ _ fact236 fact216 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact238 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact219 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact239 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact238 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact240 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact241 : ParacompactSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact218 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact242 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact227 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact243 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic15 _ _ _ fact219 fact215 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact244 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact243 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact245 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact246 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact243 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact247 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic15 _ _ _ fact228 fact232 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact248 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic16 _ _ _ fact238 fact232 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact249 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact221 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact250 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact221 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact251 : TopologyByExample.ArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_arc
theorem fact252 : Cardinal.mk (WithTopology (ℝ) ⊤) = Cardinal.continuum := TopologyByExample.IndiscreteCardinality.real_continuum
theorem fact253 : ¬(Cardinal.mk (WithTopology (ℝ) ⊤) < Cardinal.continuum) :=
  propLogic26 _ _ fact252 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (WithTopology (ℝ) ⊤)) (h1 := h1))
theorem fact254 : CompactSpace (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact255 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact256 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact255 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact257 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h466 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h466
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h466
    exact (not_subsingleton X))
theorem fact258 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic15 _ _ _ fact256 fact257 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact259 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact258 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact260 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact259 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (WithTopology (ℝ) ⊤)))
theorem fact261 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact255 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact262 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact261 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact263 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact255 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact264 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact265 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact255 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact266 : TopologyByExample.CountablyParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact261 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact267 : TopologyByExample.CountablyMetacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact266 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact268 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic14 _ _ _ fact255 fact257 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact269 : TopologyByExample.StronglyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact256 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact270 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology (ℝ) ⊤)) :=
  propLogic18 _ _ _ fact269 fact257 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact271 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact272 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact271 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact273 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact272 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact274 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact255 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact275 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact276 : ParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact254 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact277 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact251 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact278 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact264 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact279 : ¬(TopologyByExample.ScatteredSpace (WithTopology (ℝ) ⊤)) :=
  propLogic17 _ _ _ fact251 fact257 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact280 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact281 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic15 _ _ _ fact255 fact257 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact282 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic5 _ _ fact281 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact283 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic15 _ _ _ fact265 fact268 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact284 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic16 _ _ _ fact272 fact268 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact285 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic5 _ _ fact258 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact286 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic5 _ _ fact258 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact287 : T25Space TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.t25Space
theorem fact288 : T2Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact289 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.stronglyConnectedSpace
theorem fact290 : PreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact291 : LocallyPathConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.locallyPathConnectedSpace
theorem fact292 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic20 _ _ _ fact290 fact291 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact293 : TopologyByExample.ArcConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic27 _ _ _ fact288 fact292 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact294 : T1Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact288 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact295 : TopologyByExample.HasClosedPoint TopologyByExample.KModifiedHewittCorkscrew.Space :=
  have _h530 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := inferInstance
  propLogic0 _ _ fact294 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact296 : LocallyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact291 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact297 : T0Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact294 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact298 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact299 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact300 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact301 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact300 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact302 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic14 _ _ _ fact299 fact301 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact303 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact304 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact303 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact305 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact304 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact306 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact307 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact308 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact309 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic20 _ _ _ fact307 fact308 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact310 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact303 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact311 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic14 _ _ _ fact309 fact310 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact312 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic28 _ _ _ fact306 fact311 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact313 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact312 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact314 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact313 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact315 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact311 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact316 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic6 _ _ fact299 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact317 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyLine) :=
  propLogic18 _ _ _ fact309 fact301 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact318 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic8 _ _ _ fact316 fact317 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KhalimskyLine)))
theorem fact319 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact320 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact321 : ¬(DiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic25 _ _ _ fact307 fact301 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact322 : TopologyByExample.HasClosedPoint TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.hasClosedPoint
theorem fact323 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact300 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact324 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact310 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact325 : LindelofSpace TopologyByExample.KhalimskyLine :=
  propLogic6 _ _ fact308 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KhalimskyLine)))
theorem fact326 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic11 _ _ _ fact299 fact321 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact327 : LocallyPathConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic6 _ _ fact298 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact328 : LocallyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact327 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact329 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic20 _ _ _ fact307 fact327 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact330 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact315 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact331 : ¬(RegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic21 _ _ _ fact325 fact311 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact332 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic15 _ _ _ fact307 fact301 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact333 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic17 _ _ _ fact299 fact332 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact334 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic16 _ _ _ fact327 fact321 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact335 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact332 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact336 : ¬(T25Space TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact312 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact337 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic15 _ _ _ fact307 fact324 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact338 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterKuratowskiFan := TopologyByExample.DispersionExamples.knasterKuratowski_hasDispersionPoint
theorem fact339 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact338 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact340 : ¬(LocallyConnectedSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_locallyConnectedSpace
theorem fact341 : ¬(DiscreteTopology TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact340 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact342 : ¬(Subsingleton TopologyByExample.KnasterKuratowskiFan) :=
  propLogic5 _ _ fact341 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact343 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic18 _ _ _ fact339 fact342 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact344 : ¬(SigmaCompactSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_sigmaCompactSpace
theorem fact345 : ¬(CompactSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact344 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact346 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_isCompletelyMetrizableSpace
theorem fact347 : TopologicalSpace.MetrizableSpace TopologyByExample.KnasterKuratowskiFan := inferInstance
theorem fact348 : PerfectlyNormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact349 : CompletelyNormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact350 : ParacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact351 : T2Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact352 : NormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic9 _ _ _ fact350 fact351 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact353 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterKuratowskiFan := TopologyByExample.KnasterKuratowskiFan.totallyPathDisconnectedSpace
theorem fact354 : T1Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact353 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact355 : R0Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact354 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact356 : CompletelyRegularSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic9 _ _ _ fact352 fact355 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact357 : PreconnectedSpace TopologyByExample.KnasterKuratowskiFan := TopologyByExample.KnasterKuratowskiFan.preconnectedSpace
theorem fact358 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact359 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact358 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact360 : TopologyByExample.SubmetrizableSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact361 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact360 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact362 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterKuratowskiFan :=
  have _h635 : Nonempty TopologyByExample.KnasterKuratowskiFan := inferInstance
  propLogic0 _ _ fact354 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact363 : ¬(IndiscreteTopology TopologyByExample.KnasterKuratowskiFan) :=
  propLogic5 _ _ fact345 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact364 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic5 _ _ fact340 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact365 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact364 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact366 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic16 _ _ _ fact338 fact345 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact367 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic29 _ _ _ _ fact338 fact364 fact366 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterKuratowskiFan)) (h3 := h3))
theorem fact368 : RegularSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact369 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic16 _ _ _ fact347 fact346 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact370 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic17 _ _ _ fact352 fact366 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact371 : T0Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact354 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact372 : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic15 _ _ _ fact357 fact341 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact373 : ¬(TotallySeparatedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic5 _ _ fact372 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact374 : T25Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact361 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact375 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic28 _ _ _ fact347 fact346 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact376 : ¬(ZeroDimensionalSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic15 _ _ _ fact357 fact363 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact377 : ¬(CountablyCompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyCompactSpace
theorem fact378 : ¬(CompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact377 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact379 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
theorem fact380 : ¬(PerfectlyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic5 _ _ fact379 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact381 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact380 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact382 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact381 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.MADPsiSpace)))
theorem fact383 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact384 : ¬(NormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic21 _ _ _ fact383 fact379 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact385 : ¬(CompletelyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact384 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact386 : ZeroDimensionalSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact387 : CompletelyRegularSpace TopologyByExample.MADPsiSpace :=
  propLogic0 _ _ fact386 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem fact388 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MADPsiSpace) :=
  propLogic5 _ _ fact379 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact389 : ¬(DiscreteTopology TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact388 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MADPsiSpace)))
theorem fact390 : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact391 : T0Space TopologyByExample.MADPsiSpace :=
  propLogic6 _ _ fact390 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact392 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MADPsiSpace :=
  propLogic3 _ _ _ fact387 fact391 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact393 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic11 _ _ _ fact390 fact389 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact394 : ¬(LocallyConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic8 _ _ _ fact386 fact380 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact395 : ¬(LocallyPathConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic5 _ _ fact394 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact396 : ¬(ParacompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic5 _ _ fact379 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact397 : T2Space TopologyByExample.MADPsiSpace := inferInstance
theorem fact398 : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact399 : RegularSpace TopologyByExample.MADPsiSpace :=
  propLogic9 _ _ _ fact397 fact398 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem fact400 : T1Space TopologyByExample.MADPsiSpace :=
  propLogic0 _ _ fact397 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact401 : TotallyDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogic20 _ _ _ fact390 fact400 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact402 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogic6 _ _ fact401 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact403 : TotallySeparatedSpace TopologyByExample.MADPsiSpace :=
  propLogic22 _ _ _ fact386 fact391 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MADPsiSpace)))
theorem fact404 : T25Space TopologyByExample.MADPsiSpace :=
  propLogic12 _ _ _ fact391 fact399 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact405 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_weaklyLocallyCompactSpace
theorem fact406 : ¬(CompactSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact405 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact407 : ¬(FirstCountableTopology TopologyByExample.Mysior) := TopologyByExample.Mysior.not_firstCountableTopology
theorem fact408 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Mysior) :=
  propLogic5 _ _ fact407 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Mysior)))
theorem fact409 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact408 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Mysior)))
theorem fact410 : TopologyByExample.MetacompactSpace TopologyByExample.Mysior := TopologyByExample.Mysior.metacompactSpace
theorem fact411 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Mysior :=
  propLogic0 _ _ fact410 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Mysior)))
theorem fact412 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_countablyParacompactSpace
theorem fact413 : ¬(NormalSpace TopologyByExample.Mysior) :=
  propLogic21 _ _ _ fact411 fact412 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact414 : ¬(CompletelyNormalSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact413 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Mysior)))
theorem fact415 : ¬(CompletelyRegularSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_completelyRegularSpace
theorem fact416 : TotallySeparatedSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instTotallySeparatedSpace
theorem fact417 : TotallyDisconnectedSpace TopologyByExample.Mysior :=
  propLogic0 _ _ fact416 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact418 : ¬(DiscreteTopology TopologyByExample.Mysior) :=
  propLogic1 _ _ fact405 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact419 : ¬(PreconnectedSpace TopologyByExample.Mysior) :=
  propLogic8 _ _ _ fact417 fact418 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact420 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Mysior :=
  propLogic0 _ _ fact416 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Mysior)))
theorem fact421 : TopologyByExample.ScatteredSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instScatteredSpace
theorem fact422 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Mysior) :=
  propLogic11 _ _ _ fact421 fact418 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact423 : ¬(LocallyConnectedSpace TopologyByExample.Mysior) :=
  propLogic11 _ _ _ fact417 fact418 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact424 : ¬(LocallyPathConnectedSpace TopologyByExample.Mysior) :=
  propLogic5 _ _ fact423 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Mysior)))
theorem fact425 : ¬(ParacompactSpace TopologyByExample.Mysior) :=
  propLogic5 _ _ fact412 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact426 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_pseudocompactSpace
theorem fact427 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Mysior) :=
  propLogic5 _ _ fact426 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.Mysior)))
theorem fact428 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.Mysior) :=
  propLogic14 _ _ _ fact421 fact427 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.Mysior)))
theorem fact429 : ¬(PerfectlyNormalSpace TopologyByExample.Mysior) :=
  propLogic5 _ _ fact412 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact430 : RegularSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instRegularSpace
theorem fact431 : T1Space TopologyByExample.Mysior := TopologyByExample.Mysior.instT1Space
theorem fact432 : T0Space TopologyByExample.Mysior :=
  propLogic0 _ _ fact431 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Mysior)))
theorem fact433 : T2Space TopologyByExample.Mysior :=
  propLogic0 _ _ fact416 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Mysior)))
theorem fact434 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Mysior :=
  propLogic6 _ _ fact417 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact435 : T25Space TopologyByExample.Mysior :=
  propLogic6 _ _ fact416 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Mysior)))
theorem fact436 : ¬(ZeroDimensionalSpace TopologyByExample.Mysior) :=
  propLogic5 _ _ fact415 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Mysior)))
theorem fact437 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact438 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact439 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact438 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact440 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact439 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact441 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact442 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h756 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h755 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact441 h756
    exact h755
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact443 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h760 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h759 : T2Space TopologyByExample.OmegaOne := propLogic6 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact441 h760
    exact h759
theorem fact444 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact445 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic9 _ _ _ fact443 fact444 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact446 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic9 _ _ _ fact445 fact444 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact447 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact448 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact447 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact449 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact448 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact450 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact449 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOne)))
theorem fact451 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact439 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact452 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact437 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact453 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact454 : T0Space TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact453 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact455 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ _ fact446 fact454 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOne)))
theorem fact456 : ¬(IndiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact438 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact457 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic11 _ _ _ fact453 fact451 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact458 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact443 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact459 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic20 _ _ _ fact453 fact458 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact460 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic11 _ _ _ fact459 fact451 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact461 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ _ fact443 fact457 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact462 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact442 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact463 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic16 _ _ _ fact448 fact437 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact464 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic21 _ _ _ fact446 fact456 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOne)))
theorem fact465 : ¬(Subsingleton TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact452 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.OmegaOne)))
theorem fact466 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact459 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact467 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic30 _ _ _ _ fact443 fact459 fact444 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact468 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic22 _ _ _ fact467 fact454 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact469 : T25Space TopologyByExample.OmegaOne :=
  propLogic12 _ _ _ fact454 fact445 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact470 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_biconnectedSpace
theorem fact471 : ¬(CompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_compactSpace
theorem fact472 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_completelyNormalSpace
theorem fact473 : ¬(RegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_regularSpace
theorem fact474 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact473 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact475 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.ultraconnectedSpace
theorem fact476 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact475 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact477 : PreconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact476 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact478 : CountablyCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.countablyCompactSpace
theorem fact479 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic6 _ _ fact478 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact480 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact479 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact481 : LocallyConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.locallyConnectedSpace
theorem fact482 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_locallyPathConnectedSpace
theorem fact483 : NormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact475 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact484 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic16 _ _ _ fact478 fact471 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact485 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic5 _ _ fact472 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact486 : ¬(T0Space TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_t0Space
theorem fact487 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact486 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact488 : ¬(T1Space TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic5 _ _ fact486 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact489 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic5 _ _ fact488 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact490 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact491 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact492 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact493 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic6 _ _ fact492 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact494 : PerfectlyNormalSpace ℝ :=
  propLogic6 _ _ fact493 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ)))
theorem fact495 : CompletelyNormalSpace ℝ :=
  propLogic0 _ _ fact494 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ)))
theorem fact496 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact497 : CompletelyRegularSpace ℝ :=
  propLogic0 _ _ fact496 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact498 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact499 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact498 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact500 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic4 _ _ _ fact496 fact491 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact501 : ¬(CountablyCompactSpace ℝ) :=
  propLogic1 _ _ fact500 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact502 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact503 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact502 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact504 : T2Space ℝ :=
  propLogic6 _ _ fact496 (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (ℝ)))
theorem fact505 : TopologyByExample.MetacompactSpace ℝ :=
  propLogic9 _ _ _ fact503 fact504 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℝ)))
theorem fact506 : TopologyByExample.CountablyMetacompactSpace ℝ :=
  propLogic0 _ _ fact505 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℝ)))
theorem fact507 : TopologyByExample.CountablyParacompactSpace ℝ :=
  propLogic0 _ _ fact494 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℝ)))
theorem fact508 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact491 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact509 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic15 _ _ _ fact499 fact508 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact510 : ¬(DiscreteTopology ℝ) :=
  propLogic1 _ _ fact509 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℝ)))
theorem fact511 : ¬(Finite ℝ) :=
  propLogic5 _ _ fact491 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact512 : FirstCountableTopology ℝ :=
  propLogic0 _ _ fact493 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℝ)))
theorem fact513 : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic6 _ _ fact493 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact514 : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogic0 _ _ fact513 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem fact515 : T1Space ℝ :=
  propLogic0 _ _ fact504 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact516 : TopologyByExample.HasClosedPoint ℝ :=
  have _h868 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic0 _ _ fact515 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
theorem fact517 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact518 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact517 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact519 : ¬(TopologyByExample.StronglyConnectedSpace ℝ) :=
  propLogic5 _ _ fact500 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (ℝ)))
theorem fact520 : ¬(TopologyByExample.HasDispersionPoint ℝ) :=
  propLogic14 _ _ _ fact518 fact519 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-strongly-connected» (X := (ℝ)))
theorem fact521 : ¬(PreirreducibleSpace ℝ) :=
  propLogic1 _ _ fact519 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (ℝ)))
theorem fact522 : ¬(TopologyByExample.HereditarilyConnectedSpace ℝ) :=
  propLogic1 _ _ fact521 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (ℝ)))
theorem fact523 : LindelofSpace ℝ :=
  propLogic0 _ _ fact503 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
theorem fact524 : TopologyByExample.LocallyArcConnectedSpace ℝ := TopologyByExample.locallyArcConnectedSpace_of_normedSpace
theorem fact525 : ParacompactSpace ℝ :=
  propLogic6 _ _ fact493 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℝ)))
theorem fact526 : NormalSpace ℝ :=
  propLogic9 _ _ _ fact525 fact504 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℝ)))
theorem fact527 : RegularSpace ℝ :=
  propLogic6 _ _ fact497 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact528 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic25 _ _ _ fact493 fact509 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (ℝ)))
theorem fact529 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic12 _ _ _ fact493 fact523 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
theorem fact530 : SecondCountableTopology ℝ :=
  propLogic3 _ _ _ fact493 fact529 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℝ)))
theorem fact531 : ¬(Subsingleton ℝ) :=
  propLogic5 _ _ fact511 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℝ)))
theorem fact532 : T0Space ℝ :=
  propLogic0 _ _ fact515 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact533 : WeaklyLocallyCompactSpace ℝ :=
  propLogic6 _ _ fact502 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact534 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic31 _ _ _ _ fact504 fact533 fact509 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (ℝ)))
theorem fact535 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic21 _ _ _ fact498 fact531 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact536 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact534 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact537 : ¬(TopologyByExample.UltraconnectedSpace ℝ) :=
  propLogic5 _ _ fact519 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (ℝ)))
theorem fact538 : T25Space ℝ :=
  propLogic6 _ _ fact514 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem fact539 : T2Space TopologyByExample.RudinDowker.Space := inferInstance
theorem fact540 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinRealcompactification.not_realcompactSpace_original
theorem fact541 : ¬(CompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic8 _ _ _ fact539 fact540 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact542 : ¬(CompletelyNormalSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_completelyNormalSpace
theorem fact543 : ¬(PerfectlyNormalSpace TopologyByExample.RudinDowker.Space) :=
  propLogic5 _ _ fact542 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact544 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact543 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact545 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact544 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact546 : NormalSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact547 : T1Space TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact539 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact548 : R0Space TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact547 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact549 : CompletelyRegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic9 _ _ _ fact546 fact548 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact550 : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact551 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_countablyParacompactSpace
theorem fact552 : ¬(CountablyCompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact551 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact553 : ¬(∀ s : Set TopologyByExample.RudinDowker.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic4 _ _ _ fact547 fact552 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.RudinDowker.Space)) (h2 := h2))
theorem fact554 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic28 _ _ _ fact546 fact553 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact555 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic5 _ _ fact554 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact556 : ¬(PreconnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic18 _ _ _ fact550 fact555 (fun _ _ ↦ «conditional_rule.p-space-connected-strongly-connected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact557 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic13 _ _ _ fact546 fact551 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact558 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_scatteredSpace
theorem fact559 : ¬(DiscreteTopology TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact558 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact560 : T0Space TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact547 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact561 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ _ fact549 fact560 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact562 : TopologyByExample.HasClosedPoint TopologyByExample.RudinDowker.Space :=
  have _h943 : Nonempty TopologyByExample.RudinDowker.Space := inferInstance
  propLogic0 _ _ fact547 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact563 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ _ fact550 fact547 (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact564 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic6 _ _ fact563 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact565 : ¬(LocallyPathConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic4 _ _ _ fact564 fact559 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact566 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact565 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact567 : RegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic6 _ _ fact549 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact568 : ZeroDimensionalSpace TopologyByExample.RudinDowker.Space :=
  propLogic20 _ _ _ fact550 fact567 (fun _ _ ↦ «conditional_rule.p-space-regular-zero-dimensional» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact569 : ¬(LocallyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic8 _ _ _ fact568 fact543 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact570 : ¬(ParacompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic5 _ _ fact551 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact571 : ¬(Subsingleton TopologyByExample.RudinDowker.Space) :=
  propLogic5 _ _ fact559 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact572 : TotallySeparatedSpace TopologyByExample.RudinDowker.Space :=
  propLogic12 _ _ _ fact550 fact561 (fun _ _ ↦ «conditional_rule.p-space-functionally-hausdorff-totally-separated» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact573 : TotallyDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact572 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact574 : T25Space TopologyByExample.RudinDowker.Space :=
  propLogic6 _ _ fact561 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact575 : TotallySeparatedSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.totallySeparatedSpace
theorem fact576 : T2Space TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact575 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SolomonScattered)))
theorem fact577 : ¬(NormalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_normalSpace
theorem fact578 : ¬(CompactSpace TopologyByExample.SolomonScattered) :=
  propLogic8 _ _ _ fact576 fact577 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact579 : TopologyByExample.ScatteredSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.scatteredSpace
theorem fact580 : ¬(ZeroDimensionalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_zeroDimensionalSpace
theorem fact581 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic18 _ _ _ fact579 fact580 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact582 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact581 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.SolomonScattered)))
theorem fact583 : ¬(CompletelyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact577 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact584 : CompletelyRegularSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.completelyRegularSpace
theorem fact585 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_countablyMetacompactSpace
theorem fact586 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic5 _ _ fact585 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact587 : ¬(DiscreteTopology TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact580 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact588 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact575 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.SolomonScattered)))
theorem fact589 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic11 _ _ _ fact579 fact587 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact590 : TotallyDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact575 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact591 : ¬(LocallyConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic11 _ _ _ fact590 fact587 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact592 : ¬(LocallyPathConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic5 _ _ fact591 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SolomonScattered)))
theorem fact593 : ¬(ParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic5 _ _ fact586 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact594 : ¬(PerfectlyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic5 _ _ fact583 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact595 : RegularSpace TopologyByExample.SolomonScattered :=
  propLogic6 _ _ fact584 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SolomonScattered)))
theorem fact596 : T0Space TopologyByExample.SolomonScattered :=
  propLogic6 _ _ fact579 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SolomonScattered)))
theorem fact597 : T1Space TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact576 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SolomonScattered)))
theorem fact598 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic6 _ _ fact590 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact599 : T25Space TopologyByExample.SolomonScattered :=
  propLogic6 _ _ fact575 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.SolomonScattered)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared00
