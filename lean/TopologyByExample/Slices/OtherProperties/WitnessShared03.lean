/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.OtherProperties.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.ClopenTransversalSeed
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedOrdinalFunctions
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DivisorMetacompactness
public import TopologyByExample.Spaces.DivisorTopology
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RadialMetric
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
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
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.InterlockingMetacompact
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
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialMetricArcs
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpecializationPairs
public import TopologyByExample.Theorems.SpecializingArcEndpoints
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
public import TopologyByExample.Theorems.UltrafilterCardinalities
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared base-space witness facts (shard 03).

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
theorem fact0 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedCompactDispersionCantor := TopologyByExample.AttachedCompactDispersionCantor.hasDispersionPoint
theorem fact1 : TopologyByExample.BiconnectedSpace TopologyByExample.AttachedCompactDispersionCantor :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact2 : CompactSpace TopologyByExample.AttachedCompactDispersionCantor := TopologyByExample.AttachedCompactDispersionCantor.compactSpace
theorem fact3 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.AttachedCompactDispersionCantor) := TopologyByExample.AttachedCompactDispersionCantor.not_stronglyConnectedSpace
theorem fact4 : ¬(NormalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic45 _ _ _ _ fact2 fact1 fact3 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact5 : ¬(CompletelyNormalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic3 _ _ fact4 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact6 : T0Space TopologyByExample.AttachedCompactDispersionCantor := TopologyByExample.AttachedCompactDispersionCantor.t0Space
theorem fact7 : ¬(T1Space TopologyByExample.AttachedCompactDispersionCantor) := TopologyByExample.AttachedCompactDispersionCantor.not_t1Space
theorem fact8 : ¬(R0Space TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic23 _ _ _ fact6 fact7 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact9 : ¬(RegularSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact10 : ¬(CompletelyRegularSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact11 : ¬(LocallyConnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic24 _ _ _ fact0 fact3 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-strongly-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact12 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact13 : ¬(T2Space TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact14 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic3 _ _ fact13 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact15 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic24 _ _ _ fact1 fact3 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact16 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic3 _ _ fact8 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact17 : SigmaCompactSpace TopologyByExample.AttachedCompactDispersionCantor :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact18 : ¬(TotallyDisconnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact19 : ¬(TotallySeparatedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact20 : ¬(T25Space TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact21 : WeaklyLocallyCompactSpace TopologyByExample.AttachedCompactDispersionCantor :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact22 : ¬(ZeroDimensionalSpace TopologyByExample.AttachedCompactDispersionCantor) :=
  propLogic26 _ _ _ fact6 fact19 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AttachedCompactDispersionCantor)))
theorem fact23 : ∃ s : Set TopologyByExample.BingExampleG.Space, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.BingExampleG.closed_discrete_continuum
theorem fact24 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_weaklyLocallyCompactSpace
theorem fact25 : ¬(CompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic3 _ _ fact24 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact26 : CompletelyNormalSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact27 : ZeroDimensionalSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact28 : CompletelyRegularSpace TopologyByExample.BingExampleG.Space :=
  propLogic1 _ _ fact27 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact29 : ¬(PerfectlyNormalSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_perfectlyNormalSpace
theorem fact30 : ¬(IndiscreteTopology TopologyByExample.BingExampleG.Space) :=
  propLogic3 _ _ fact29 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact31 : ¬(PreconnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic8 _ _ _ fact27 fact30 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact32 : ¬(∀ S : Set (Set TopologyByExample.BingExampleG.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BingExampleG.not_countableChainCondition
theorem fact33 : ¬(∀ s : Set TopologyByExample.BingExampleG.Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic28 _ _ fact23 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.BingExampleG.Space)) (h1 := h1))
theorem fact34 : ¬(∀ s : Set TopologyByExample.BingExampleG.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic4 _ _ fact33 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.BingExampleG.Space)) (h1 := h1))
theorem fact35 : ¬(CountablyCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact36 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact37 : ¬(FirstCountableTopology TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_firstCountableTopology
theorem fact38 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_metacompactSpace
theorem fact39 : ¬(ParacompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact40 : ¬(LindelofSpace TopologyByExample.BingExampleG.Space) :=
  propLogic31 _ _ _ fact36 fact39 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact41 : ¬(LocallyConnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic8 _ _ _ fact27 fact29 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact42 : ¬(LocallyPathConnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact41 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact43 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingExampleG.Space) :=
  propLogic3 _ _ fact29 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact44 : NormalSpace TopologyByExample.BingExampleG.Space :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact45 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact46 : RegularSpace TopologyByExample.BingExampleG.Space :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact47 : TopologyByExample.ScatteredSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact48 : ¬(SecondCountableTopology TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact49 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact32 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact50 : ¬(SeqCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact51 : ¬(SigmaCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact52 : T0Space TopologyByExample.BingExampleG.Space :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact53 : TotallySeparatedSpace TopologyByExample.BingExampleG.Space :=
  propLogic18 _ _ _ fact27 fact52 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact54 : T2Space TopologyByExample.BingExampleG.Space :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact55 : T1Space TopologyByExample.BingExampleG.Space :=
  propLogic1 _ _ fact54 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact56 : TotallyDisconnectedSpace TopologyByExample.BingExampleG.Space :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact57 : T25Space TopologyByExample.BingExampleG.Space :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact58 : CompactSpace TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.compactSpace
theorem fact59 : T1Space TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.t1Space
theorem fact60 : R0Space TopologyByExample.CircleDoubledSequence :=
  propLogic1 _ _ fact59 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact61 : T0Space TopologyByExample.CircleDoubledSequence :=
  propLogic1 _ _ fact59 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact62 : SigmaCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact63 : LindelofSpace TopologyByExample.CircleDoubledSequence :=
  propLogic1 _ _ fact62 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact64 : LocallyPathConnectedSpace TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.locallyPathConnectedSpace
theorem fact65 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleDoubledSequence) := TopologyByExample.CircleDoubledSequence.not_locallyArcConnectedSpace
theorem fact66 : ¬(T2Space TopologyByExample.CircleDoubledSequence) :=
  propLogic20 _ _ _ fact64 fact65 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact67 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact68 : ¬(CompletelyRegularSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic46 _ _ _ _ fact61 fact63 fact67 (fun _ _ _ ↦ «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact69 : ¬(NormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic14 _ _ _ fact60 fact68 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact70 : ¬(CompletelyNormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic3 _ _ fact69 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact71 : CountablyCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact72 : ¬(DiscreteTopology TopologyByExample.CircleDoubledSequence) :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact73 : LocallyConnectedSpace TopologyByExample.CircleDoubledSequence :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact74 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact75 : ¬(PerfectlyNormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact76 : ¬(T25Space TopologyByExample.CircleDoubledSequence) :=
  propLogic4 _ _ fact66 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact77 : ¬(RegularSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic25 _ _ _ fact61 fact76 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact78 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic22 _ _ _ fact73 fact72 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact79 : ¬(TotallySeparatedSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic4 _ _ fact66 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact80 : WeaklyLocallyCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact81 : ¬(ZeroDimensionalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic26 _ _ _ fact61 fact79 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact82 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_locallyRelativelyCompactSpace
theorem fact83 : ¬(CompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact82 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact84 : T1Space TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact85 : R0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact86 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_semiregularSpace
theorem fact87 : ¬(RegularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact86 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact88 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact87 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact89 : ¬(NormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic14 _ _ _ fact85 fact88 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact90 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact91 : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.scatteredSpace
theorem fact92 : TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic17 _ _ _ fact91 fact84 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact93 : ¬(ExtremallyDisconnected TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_extremallyDisconnected
theorem fact94 : ¬(DiscreteTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact93 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact95 : ¬(PreconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic8 _ _ _ fact92 fact94 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact96 : SeqCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.seqCompactSpace
theorem fact97 : CountablyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact98 : FirstCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact99 : ¬(LindelofSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic20 _ _ _ fact97 fact83 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact100 : ¬(LocallyConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic14 _ _ _ fact92 fact94 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact101 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact102 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact87 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact103 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact104 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact90 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact105 : ¬(SecondCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact99 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact106 : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.separableSpace
theorem fact107 : ¬(SigmaCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact99 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact108 : T0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact109 : WeaklyLocallyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.weaklyLocallyCompactSpace
theorem fact110 : ¬(T2Space TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic14 _ _ _ fact109 fact87 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact111 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact112 : ¬(T25Space TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact113 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact114 : TopologyByExample.ArcConnectedSpace (CofiniteTopology ℝ) :=
  have h174 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h174
    exact (TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum))
theorem fact115 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℝ)) :=
  have h176 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h177 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h176
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h177
  have h178 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h176
    let h_uncountable := h177
    exact (inferInstance))
  let : Infinite ℝ := h178
  (by
    let X := ℝ
    let h_continuum := h176
    let h_uncountable := h177
    let h_infinite := h178
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact116 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact117 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h184 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h185 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h184
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h185
  have h186 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h184
    let h_uncountable := h185
    exact (inferInstance))
  let : Infinite ℝ := h186
  (by
    let X := ℝ
    let h_continuum := h184
    let h_uncountable := h185
    let h_infinite := h186
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact118 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℝ)))
theorem fact119 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact120 : R0Space (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact119 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (CofiniteTopology ℝ)))
theorem fact121 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h195 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h196 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h195
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h196
  (by
    let X := ℝ
    let h_continuum := h195
    let h_uncountable := h196
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact122 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact121 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact123 : ¬(IndiscreteTopology (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact122 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact124 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic20 _ _ _ fact120 fact123 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (CofiniteTopology ℝ)))
theorem fact125 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic23 _ _ _ fact118 fact124 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℝ)))
theorem fact126 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact125 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact127 : T0Space (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact119 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact128 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h208 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h209 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h208
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h209
  have h210 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h208
    let h_uncountable := h209
    exact (inferInstance))
  let : Infinite ℝ := h210
  (by
    let X := ℝ
    let h_continuum := h208
    let h_uncountable := h209
    let h_infinite := h210
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact129 : ¬(T25Space (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact128 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact130 : ¬(RegularSpace (CofiniteTopology ℝ)) :=
  propLogic25 _ _ _ fact127 fact129 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact131 : ¬(CompletelyRegularSpace (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact130 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (CofiniteTopology ℝ)))
theorem fact132 : PreconnectedSpace (CofiniteTopology ℝ) :=
  have h215 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h216 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h215
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h216
  have h217 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h215
    let h_uncountable := h216
    exact (inferInstance))
  let : Infinite ℝ := h217
  (by
    let X := ℝ
    let h_continuum := h215
    let h_uncountable := h216
    let h_infinite := h217
    exact (inferInstance))
theorem fact133 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact134 : TopologyByExample.HasClosedPoint (CofiniteTopology ℝ) :=
  have h222 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h223 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h222
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h223
  have h224 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h222
    let h_uncountable := h223
    exact (inferInstance))
  let : Infinite ℝ := h224
  have _h221 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h222
    let h_uncountable := h223
    let h_infinite := h224
    exact (inferInstance))
  propLogic1 _ _ fact119 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact135 : SigmaCompactSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact136 : LindelofSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact137 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h231 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h231
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact138 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact139 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact137 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact140 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact128 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact141 : TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact142 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ _ fact133 fact121 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact143 : TopologicalSpace.SeparableSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact144 : SeqCompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact145 : ¬(Subsingleton (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact115 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact146 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ _ fact132 fact145 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact147 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact128 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact148 : WeaklyLocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact149 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic26 _ _ _ fact127 fact147 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact150 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_biconnected
theorem fact151 : CompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.compactSpace
theorem fact152 : PreirreducibleSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.preirreducible
theorem fact153 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact152 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact154 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.totallyPathDisconnected
theorem fact155 : ¬(Subsingleton TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic4 _ _ fact150 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact156 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic19 _ _ _ fact154 fact155 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact157 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic4 _ _ fact156 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact158 : ¬(NormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic23 _ _ _ fact153 fact157 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact159 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact158 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact160 : T1Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic1 _ _ fact154 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact161 : T0Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic1 _ _ fact160 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact162 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic25 _ _ _ fact153 fact155 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact163 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ _ fact161 fact162 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact164 : PreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact165 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_separable
theorem fact166 : ¬(Countable TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact165 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact167 : ∀ S : Set (Set TopologyByExample.CofiniteRightRayOmegaOnePlusOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact152 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact168 : CountablyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact169 : ¬(DiscreteTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic22 _ _ _ fact167 fact166 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (h1 := h1))
theorem fact170 : ¬(SequentialSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_sequential
theorem fact171 : ¬(FrechetUrysohnSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact170 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact172 : ¬(FirstCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact173 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  have _h288 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := inferInstance
  propLogic1 _ _ fact160 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact174 : ¬(SecondCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact165 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact175 : ¬(IndiscreteTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact174 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact176 : SigmaCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact177 : LindelofSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic1 _ _ fact176 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact178 : LocallyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact152 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact179 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic24 _ _ _ fact164 fact156 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact180 : ¬(T2Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic6 _ _ _ fact152 fact155 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact181 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact180 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact182 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic6 _ _ _ fact168 fact172 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact183 : ¬(RegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic6 _ _ _ fact152 fact175 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact184 : SeqCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.seqCompactSpace
theorem fact185 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic6 _ _ _ fact164 fact169 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact186 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic4 _ _ fact180 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact187 : ¬(T25Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic4 _ _ fact180 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact188 : WeaklyLocallyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact189 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic6 _ _ _ fact164 fact175 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact190 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact191 : TopologicalSpace.MetrizableSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact192 : ParacompactSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact191 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact193 : T2Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact191 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact194 : NormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic5 _ _ _ fact192 fact193 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact195 : TotallyDisconnectedSpace TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact196 : T1Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic1 _ _ fact195 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact197 : T0Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic1 _ _ fact196 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact198 : ¬(TotallySeparatedSpace TopologyByExample.ClopenTransversalSeed.Space) := TopologyByExample.ClopenTransversalSeed.not_totallySeparatedSpace
theorem fact199 : ¬(ZeroDimensionalSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic26 _ _ _ fact197 fact198 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact200 : ¬(SigmaCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic47 _ _ _ _ _ fact194 fact193 fact195 fact199 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact201 : ¬(CompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic3 _ _ fact200 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact202 : PerfectlyNormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact191 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact203 : CompletelyNormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic1 _ _ fact202 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact204 : R0Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic1 _ _ fact196 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact205 : CompletelyRegularSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic5 _ _ _ fact194 fact204 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact206 : ¬(DiscreteTopology TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic3 _ _ fact199 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact207 : ¬(PreconnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic8 _ _ _ fact195 fact206 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact208 : SecondCountableTopology TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact209 : LindelofSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic1 _ _ fact208 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact210 : ¬(CountablyCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic11 _ _ _ fact209 fact201 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact211 : FirstCountableTopology TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic1 _ _ fact208 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact212 : ¬(LocallyConnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic14 _ _ _ fact195 fact206 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact213 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact195 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact214 : ¬(LocallyPathConnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic11 _ _ _ fact213 fact206 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact215 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact216 : RegularSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact191 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact217 : TopologicalSpace.SeparableSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact208 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact218 : ¬(SeqCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic22 _ _ _ fact191 fact201 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact219 : T25Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic7 _ _ _ fact197 fact216 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact220 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic40 _ _ _ _ fact193 fact195 fact199 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact221 : TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.arcConnectedSpace
theorem fact222 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact223 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact224 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact225 : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ _ fact222 fact224 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact226 : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact227 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact221 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact228 : PreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact227 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact229 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact222 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact230 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact229 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact231 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact232 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact233 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact224 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact234 : TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare :=
  have _h391 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic1 _ _ fact233 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact235 : SigmaCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact222 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact236 : LindelofSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact235 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact237 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact238 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact239 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic4 _ _ fact223 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact240 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact239 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact241 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ _ fact222 fact224 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact242 : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact222 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact243 : RegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ _ fact224 fact242 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact244 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact245 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact244 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact246 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact232 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact247 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ _ fact246 fact229 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact248 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact233 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact249 : ¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic6 _ _ _ fact237 fact238 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact250 : ¬(TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic48 _ _ _ _ fact224 fact242 fact249 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact251 : ¬(TotallySeparatedSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic4 _ _ fact250 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact252 : T25Space TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ _ fact248 fact243 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact253 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact254 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact255 : ¬(CountablyCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic8 _ _ _ fact253 fact254 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact256 : ¬(CompactSpace TopologyByExample.CountableBouquet) :=
  propLogic3 _ _ fact255 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact257 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact253 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact258 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact257 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact259 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact260 : R0Space TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact259 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact261 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic5 _ _ _ fact258 fact260 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact262 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact263 : PreconnectedSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact262 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact264 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact253 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact265 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact254 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact266 : ¬(DiscreteTopology TopologyByExample.CountableBouquet) :=
  propLogic3 _ _ fact265 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CountableBouquet)))
theorem fact267 : T0Space TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact259 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CountableBouquet)))
theorem fact268 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ _ fact261 fact267 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CountableBouquet)))
theorem fact269 : TopologyByExample.HasClosedPoint TopologyByExample.CountableBouquet :=
  have _h448 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  propLogic1 _ _ fact259 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact270 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact254 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact271 : ¬(IndiscreteTopology TopologyByExample.CountableBouquet) :=
  propLogic3 _ _ fact270 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact272 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact273 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact272 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact274 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.locallyArcConnectedSpace
theorem fact275 : LocallyPathConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact274 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact276 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact275 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact277 : TopologyByExample.RealcompactSpace TopologyByExample.CountableBouquet :=
  propLogic12 _ _ _ _ fact261 fact267 fact273 (fun _ _ _ ↦ «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact278 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact261 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact279 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact280 : ¬(SeqCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact255 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact281 : T2Space TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact277 (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (TopologyByExample.CountableBouquet)))
theorem fact282 : ¬(TotallyDisconnectedSpace TopologyByExample.CountableBouquet) :=
  propLogic6 _ _ _ fact263 fact266 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CountableBouquet)))
theorem fact283 : ¬(TotallySeparatedSpace TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact282 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CountableBouquet)))
theorem fact284 : T25Space TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact268 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.CountableBouquet)))
theorem fact285 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic20 _ _ _ fact253 fact254 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact286 : ¬(ZeroDimensionalSpace TopologyByExample.CountableBouquet) :=
  propLogic6 _ _ _ fact263 fact271 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CountableBouquet)))
theorem fact287 : T2Space TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact288 : ¬(NormalSpace TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_normalSpace
theorem fact289 : ¬(CompactSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic8 _ _ _ fact287 fact288 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact290 : ¬(CompletelyNormalSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic3 _ _ fact288 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact291 : TopologyByExample.ScatteredSpace TopologyByExample.DeletedOrdinalSquare := TopologyByExample.DeletedOrdinalSquare.scatteredSpace
theorem fact292 : T1Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic1 _ _ fact287 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact293 : TotallyDisconnectedSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic17 _ _ _ fact291 fact292 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact294 : ¬(FirstCountableTopology TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_firstCountableTopology
theorem fact295 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic4 _ _ fact294 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact296 : ¬(DiscreteTopology TopologyByExample.DeletedOrdinalSquare) :=
  propLogic3 _ _ fact295 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact297 : ¬(PreconnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic8 _ _ _ fact293 fact296 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact298 : ¬(∀ S : Set (Set TopologyByExample.DeletedOrdinalSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.DeletedOrdinalSquare.not_countableChainCondition
theorem fact299 : WeaklyLocallyCompactSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact300 : RegularSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic5 _ _ _ fact287 fact299 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact301 : ¬(LindelofSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic19 _ _ _ fact300 fact288 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact302 : ZeroDimensionalSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact303 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic11 _ _ _ fact299 fact294 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact304 : ¬(LocallyConnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic8 _ _ _ fact302 fact303 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact305 : ¬(LocallyPathConnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact306 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic4 _ _ fact297 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact307 : ¬(SecondCountableTopology TopologyByExample.DeletedOrdinalSquare) :=
  propLogic4 _ _ fact294 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact308 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic4 _ _ fact298 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact309 : SeqCompactSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact310 : ¬(SigmaCompactSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic4 _ _ fact301 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact311 : T0Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic2 _ _ fact291 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact312 : TotallySeparatedSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic18 _ _ _ fact302 fact311 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact313 : T25Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic7 _ _ _ fact311 fact300 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact314 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact315 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h519 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h519
  have h520 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h519
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h520
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h519
    let h_infinite := h520
    exact (Infinite.not_finite))
theorem fact316 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic25 _ _ _ fact314 fact315 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact317 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact314 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact318 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact317 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact319 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact315 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact320 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic25 _ _ _ fact314 fact319 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact321 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h531 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h531
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h531
    exact (not_countable))
theorem fact322 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic14 _ _ _ fact314 fact321 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact323 : ¬(∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic11 _ _ _ fact314 fact321 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (WithDiscreteTopology ℝ)) (h2 := h2))
theorem fact324 : TopologyByExample.FullyT4Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact314 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (WithDiscreteTopology ℝ)))
theorem fact325 : ¬(CountablyCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact324 fact316 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact326 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact314 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact327 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact326 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact328 : ¬(∀ s : Set (WithDiscreteTopology ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic4 _ _ fact323 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact329 : ¬(LindelofSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact323 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (WithDiscreteTopology ℝ)))
theorem fact330 : TopologyByExample.LocallyArcConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact314 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact331 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact314 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact332 : LocallyPathConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact330 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact333 : ParacompactSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact326 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (WithDiscreteTopology ℝ)))
theorem fact334 : ¬(TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact320 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact335 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact326 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact336 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact314 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact337 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact322 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact338 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact337 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithDiscreteTopology ℝ)))
theorem fact339 : ¬(SeqCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic22 _ _ _ fact326 fact316 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact340 : ¬(SigmaCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact329 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (WithDiscreteTopology ℝ)))
theorem fact341 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact336 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact342 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact326 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact343 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact342 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact344 : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogic18 _ _ _ fact317 fact341 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact345 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact344 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact346 : ¬(TopologyByExample.UltraconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact328 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact347 : T25Space (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ _ fact341 fact335 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (WithDiscreteTopology ℝ)))
theorem fact348 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact314 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact349 : AlexandrovDiscrete TopologyByExample.DivisorTopology := inferInstance
theorem fact350 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_locallyRelativelyCompactSpace
theorem fact351 : ¬(CompactSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact350 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact352 : ¬(CompletelyNormalSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_completelyNormalSpace
theorem fact353 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_semiregularSpace
theorem fact354 : ¬(RegularSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact353 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DivisorTopology)))
theorem fact355 : ¬(CompletelyRegularSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact354 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact356 : TopologyByExample.UltraconnectedSpace TopologyByExample.DivisorTopology := TopologyByExample.DivisorTopology.ultraconnectedSpace
theorem fact357 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact356 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact358 : PreconnectedSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact357 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact359 : Countable TopologyByExample.DivisorTopology := inferInstance
theorem fact360 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_countablyMetacompactSpace
theorem fact361 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact360 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact362 : ¬(CountablyCompactSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact361 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact363 : FirstCountableTopology TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact349 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.DivisorTopology)))
theorem fact364 : LindelofSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact359 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.DivisorTopology)))
theorem fact365 : LocallyCompactSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact349 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact366 : LocallyPathConnectedSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact349 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact367 : LocallyConnectedSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact366 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact368 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact360 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact369 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact354 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact370 : NormalSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact356 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.DivisorTopology)))
theorem fact371 : ¬(PerfectlyNormalSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact352 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DivisorTopology)))
theorem fact372 : TopologyByExample.ScatteredSpace TopologyByExample.DivisorTopology := TopologyByExample.DivisorTopology.scatteredSpace
theorem fact373 : SecondCountableTopology TopologyByExample.DivisorTopology :=
  propLogic17 _ _ _ fact359 fact363 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.DivisorTopology)))
theorem fact374 : TopologicalSpace.SeparableSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact359 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.DivisorTopology)))
theorem fact375 : ¬(SeqCompactSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact362 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact376 : SigmaCompactSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact359 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact377 : T0Space TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact372 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DivisorTopology)))
theorem fact378 : ¬(T1Space TopologyByExample.DivisorTopology) :=
  propLogic6 _ _ _ fact359 fact368 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact379 : ¬(T2Space TopologyByExample.DivisorTopology) :=
  propLogic22 _ _ _ fact376 fact368 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact380 : ¬(TotallyDisconnectedSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact378 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.DivisorTopology)))
theorem fact381 : ¬(TotallySeparatedSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact379 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DivisorTopology)))
theorem fact382 : ¬(T25Space TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact379 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DivisorTopology)))
theorem fact383 : WeaklyLocallyCompactSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact365 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact384 : ¬(ZeroDimensionalSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact355 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact385 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) := fun h ↦ h TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ
theorem fact386 : ¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  have _h643 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
  propLogic3 _ _ fact385 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact387 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact388 : CompletelyRegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact387 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact389 : RegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic2 _ _ fact388 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact390 : ¬(CountablyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic14 _ _ _ fact389 fact386 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact391 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact390 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact392 : ¬(CompletelyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_completelyNormalSpace
theorem fact393 : ¬(PerfectlyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic4 _ _ fact392 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact394 : ¬(IndiscreteTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact393 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact395 : ¬(PreconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic8 _ _ _ fact387 fact394 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact396 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
theorem fact397 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
theorem fact398 : ¬(FrechetUrysohnSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact397 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact399 : ¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact398 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact400 : ¬(LocallyConnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic8 _ _ _ fact387 fact393 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact401 : ¬(LocallyPathConnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic4 _ _ fact400 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact402 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_submetrizableSpace
theorem fact403 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact402 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact404 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic4 _ _ fact395 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact405 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic4 _ _ fact396 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact406 : ¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact405 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact407 : SigmaCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact408 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact409 : T1Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact408 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact410 : T0Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact409 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact411 : TotallySeparatedSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic18 _ _ _ fact387 fact410 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact412 : TotallyDisconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact411 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact413 : T25Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic7 _ _ _ fact410 fact389 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact414 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic22 _ _ _ fact389 fact386 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact415 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.almostDiscreteSpace
theorem fact416 : TopologyByExample.AnticompactSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.anticompactSpace
theorem fact417 : ¬(Countable TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_countable
theorem fact418 : ¬(SigmaCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic6 _ _ _ fact416 fact417 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact419 : ¬(CompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact418 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact420 : CompletelyNormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact415 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact421 : ¬(R0Space TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_r0Space
theorem fact422 : ¬(RegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact421 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact423 : ¬(CompletelyRegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact422 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact424 : ¬(PreconnectedSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_preconnectedSpace
theorem fact425 : ¬(∀ S : Set (Set TopologyByExample.FortissimoSierpinski), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6 _ _ _ fact415 fact417 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)) (h2 := h2))
theorem fact426 : ¬(∀ s : Set TopologyByExample.FortissimoSierpinski, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.FortissimoSierpinski.not_limitPointCompact
theorem fact427 : ¬(CountablyCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact426 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact428 : ¬(SequentialSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_sequentialSpace
theorem fact429 : ¬(FrechetUrysohnSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact428 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact430 : ¬(FirstCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact429 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact431 : LindelofSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.lindelofSpace
theorem fact432 : ¬(LocallyConnectedSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_locallyConnectedSpace
theorem fact433 : ¬(LocallyPathConnectedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact432 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact434 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact422 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact435 : NormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact420 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact436 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact424 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact437 : ¬(PerfectlyNormalSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact421 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact438 : TopologyByExample.ScatteredSpace TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact415 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact439 : ¬(SecondCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact430 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact440 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact425 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact441 : T0Space TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact438 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact442 : ¬(T1Space TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact421 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact443 : ¬(T2Space TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact442 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact444 : ¬(TotallyDisconnectedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact442 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact445 : ¬(TotallySeparatedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact443 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact446 : ¬(T25Space TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact443 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact447 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic6 _ _ _ fact431 fact418 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact448 : ¬(ZeroDimensionalSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact423 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact449 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact450 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact451 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact452 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 _ _ _ fact450 fact451 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact453 : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 _ _ _ fact452 fact451 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact454 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact455 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact454 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact456 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact455 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact457 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact458 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact457 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact459 : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact458 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact460 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact461 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic20 _ _ _ fact455 fact449 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact462 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
theorem fact463 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact462 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact464 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic30 _ _ _ _ fact450 fact463 fact451 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact465 : ¬(LocallyConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic8 _ _ _ fact464 fact457 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact466 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact463 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact467 : ¬(LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic11 _ _ _ fact466 fact459 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact468 : NormalSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instNormalSpace
theorem fact469 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact470 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact460 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact471 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact472 : ¬(SigmaCompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact461 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact473 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact469 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact474 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact450 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact475 : T25Space TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact462 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact476 : AlexandrovDiscrete TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instAlexandrovDiscrete
theorem fact477 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact478 : ¬(CountablyCompactSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_countablyCompactSpace
theorem fact479 : ¬(CompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic3 _ _ fact478 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact480 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact481 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
theorem fact482 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic3 _ _ fact481 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact483 : ¬(CompletelyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic19 _ _ _ fact480 fact482 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact484 : TopologyByExample.StronglyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact480 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact485 : ¬(IndiscreteTopology TopologyByExample.InterlockingInterval) :=
  propLogic3 _ _ fact481 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact486 : ¬(CompletelyRegularSpace TopologyByExample.InterlockingInterval) :=
  propLogic19 _ _ _ fact484 fact485 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.InterlockingInterval)))
theorem fact487 : TopologyByExample.PathPreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact477 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact488 : PreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic1 _ _ fact487 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact489 : TopologyByExample.MetacompactSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.metacompactSpace
theorem fact490 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.InterlockingInterval :=
  propLogic1 _ _ fact489 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact491 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic14 _ _ _ fact480 fact478 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact492 : SecondCountableTopology TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instSecondCountableTopology
theorem fact493 : FirstCountableTopology TopologyByExample.InterlockingInterval :=
  propLogic1 _ _ fact492 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.InterlockingInterval)))
theorem fact494 : LindelofSpace TopologyByExample.InterlockingInterval :=
  propLogic1 _ _ fact492 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.InterlockingInterval)))
theorem fact495 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact496 : LocallyCompactSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact476 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact497 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact480 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact498 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact495 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact499 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact500 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact499 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact501 : ¬(T2Space TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact500 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact502 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.InterlockingInterval) :=
  propLogic3 _ _ fact501 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InterlockingInterval)))
theorem fact503 : ¬(NormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic26 _ _ _ fact490 fact491 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact504 : ¬(PerfectlyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact491 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact505 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact492 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.InterlockingInterval)))
theorem fact506 : ¬(RegularSpace TopologyByExample.InterlockingInterval) :=
  propLogic14 _ _ _ fact505 fact491 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact507 : TopologicalSpace.SeparableSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact492 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.InterlockingInterval)))
theorem fact508 : ¬(SeqCompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact478 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact509 : WeaklyLocallyCompactSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact496 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact510 : SigmaCompactSpace TopologyByExample.InterlockingInterval :=
  propLogic0 _ _ _ fact494 fact509 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact511 : ¬(TotallyDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact500 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact512 : ¬(TotallySeparatedSpace TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact501 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.InterlockingInterval)))
theorem fact513 : ¬(T25Space TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact501 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.InterlockingInterval)))
theorem fact514 : ¬(ZeroDimensionalSpace TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact486 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact515 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact516 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact517 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact518 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact517 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact519 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact518 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact520 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact521 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact522 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic17 _ _ _ fact520 fact521 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact523 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact517 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact524 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic23 _ _ _ fact522 fact523 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact525 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact524 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact526 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact527 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact526 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact528 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact516 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact529 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyLine) :=
  propLogic25 _ _ _ fact522 fact528 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact530 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic8 _ _ _ fact527 fact529 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KhalimskyLine)))
theorem fact531 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact515 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact532 : TopologyByExample.HasClosedPoint TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.hasClosedPoint
theorem fact533 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact523 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact534 : LindelofSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact521 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KhalimskyLine)))
theorem fact535 : LocallyPathConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact515 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact536 : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.locallyRelativelyCompactSpace
theorem fact537 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact538 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic22 _ _ _ fact537 fact524 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact539 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact538 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact540 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic17 _ _ _ fact520 fact535 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact541 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact525 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact542 : ¬(RegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic26 _ _ _ fact534 fact524 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact543 : TopologicalSpace.SeparableSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact521 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact544 : ¬(SeqCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact518 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact545 : SigmaCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact521 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact546 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic6 _ _ _ fact520 fact528 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact547 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic24 _ _ _ fact526 fact546 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact548 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact546 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact549 : ¬(T25Space TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact538 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact550 : WeaklyLocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact536 (fun _ ↦ «conditional_rule.locally-relatively-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact551 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic6 _ _ _ fact520 fact533 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact552 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact553 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact552 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact554 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact555 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact556 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact555 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact557 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic49 _ _ _ _ fact553 fact554 fact556 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact558 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact559 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h894 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h893 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic1 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact558 h894
    exact h893
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact560 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h897 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h896 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic2 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact558 h897
    exact h896
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact561 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h898 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h895 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic1 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact560 h898
    exact h895
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact562 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h902 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h901 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic2 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact560 h902
    exact h901
theorem fact563 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact559 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact564 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic5 _ _ _ fact562 fact563 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact565 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic5 _ _ _ fact564 fact563 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact566 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact567 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact559 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact568 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact555 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact569 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic6 _ _ _ fact559 fact568 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact570 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact569 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact571 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
theorem fact572 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h916 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  propLogic1 _ _ fact553 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact573 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact555 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact574 : ¬(IndiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact556 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact575 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact559 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact576 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact575 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact577 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic11 _ _ _ fact552 fact570 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact578 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact561 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact579 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact557 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact580 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic19 _ _ _ fact552 fact579 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact581 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic22 _ _ _ fact576 fact573 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact582 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact555 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact583 : ¬(SecondCountableTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact582 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact584 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h941 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) → (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
    have h940 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := propLogic7 (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) fact560 fact567 h941
    exact h940
theorem fact585 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact553 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact586 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic6 _ _ _ fact566 fact570 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact587 : ¬(TotallySeparatedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact586 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact588 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic7 _ _ _ fact585 fact564 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact589 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic6 _ _ _ fact566 fact574 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact590 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact591 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
theorem fact592 : ¬(NormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic26 _ _ _ fact590 fact591 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact593 : ¬(CompletelyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic3 _ _ fact592 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact594 : ZeroDimensionalSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact595 : CompletelyRegularSpace TopologyByExample.MADPsiSpace :=
  propLogic1 _ _ fact594 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem fact596 : FirstCountableTopology TopologyByExample.MADPsiSpace := inferInstance
theorem fact597 : T2Space TopologyByExample.MADPsiSpace := inferInstance
theorem fact598 : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact599 : RegularSpace TopologyByExample.MADPsiSpace :=
  propLogic5 _ _ _ fact597 fact598 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem fact600 : ¬(LindelofSpace TopologyByExample.MADPsiSpace) :=
  propLogic19 _ _ _ fact599 fact592 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact601 : ¬(PerfectlyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic4 _ _ fact591 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact602 : ¬(LocallyConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic8 _ _ _ fact594 fact601 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact603 : ¬(LocallyPathConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic4 _ _ fact602 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact604 : ¬(SecondCountableTopology TopologyByExample.MADPsiSpace) :=
  propLogic4 _ _ fact600 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.MADPsiSpace)))
theorem fact605 : TopologicalSpace.SeparableSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact606 : ¬(SigmaCompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic4 _ _ fact600 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.MADPsiSpace)))
theorem fact607 : ∃ s : Set TopologyByExample.RadialInterval, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialInterval.exists_closed_discrete_continuum_le
theorem fact608 : PerfectlyNormalSpace TopologyByExample.RadialInterval := inferInstance
theorem fact609 : ¬(FirstCountableTopology TopologyByExample.RadialInterval) := TopologyByExample.RadialInterval.not_firstCountableTopology
theorem fact610 : ¬(CountablyCompactSpace TopologyByExample.RadialInterval) :=
  propLogic8 _ _ _ fact608 fact609 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact611 : ¬(CompactSpace TopologyByExample.RadialInterval) :=
  propLogic3 _ _ fact610 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact612 : CompletelyNormalSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact608 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact613 : NormalSpace TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact612 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact614 : T1Space TopologyByExample.RadialInterval := inferInstance
theorem fact615 : R0Space TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact614 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RadialInterval)))
theorem fact616 : CompletelyRegularSpace TopologyByExample.RadialInterval :=
  propLogic5 _ _ _ fact613 fact615 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact617 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialInterval := inferInstance
theorem fact618 : PreconnectedSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact617 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact619 : ¬(∀ s : Set TopologyByExample.RadialInterval, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic28 _ _ fact607 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.RadialInterval)) (h1 := h1))
theorem fact620 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact608 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialInterval)))
theorem fact621 : T0Space TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact614 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact622 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialInterval :=
  propLogic0 _ _ _ fact616 fact621 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RadialInterval)))
theorem fact623 : TopologyByExample.HasClosedPoint TopologyByExample.RadialInterval :=
  have _h995 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic1 _ _ fact614 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialInterval)))
theorem fact624 : ¬(LindelofSpace TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact619 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.RadialInterval)))
theorem fact625 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialInterval := TopologyByExample.RadialInterval.locallyArcConnectedSpace
theorem fact626 : LocallyPathConnectedSpace TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact625 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact627 : LocallyConnectedSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact626 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact628 : RegularSpace TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact616 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact629 : ¬(SecondCountableTopology TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact609 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact630 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RadialInterval) :=
  propLogic50 _ _ _ fact607 fact620 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RadialInterval)) (h2 := h2))
theorem fact631 : ¬(SeqCompactSpace TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact610 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact632 : ¬(SigmaCompactSpace TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact624 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RadialInterval)))
theorem fact633 : T25Space TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact622 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialInterval)))
theorem fact634 : T2Space TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact633 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialInterval)))
theorem fact635 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialInterval) :=
  propLogic20 _ _ _ fact608 fact609 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact636 : ∃ s : Set TopologyByExample.RadialMetric, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialMetric.exists_closed_discrete_continuum_le
theorem fact637 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialMetric) := TopologyByExample.RadialMetric.not_weaklyLocallyCompactSpace
theorem fact638 : ¬(CompactSpace TopologyByExample.RadialMetric) :=
  propLogic3 _ _ fact637 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RadialMetric)))
theorem fact639 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RadialMetric := inferInstance
theorem fact640 : TopologicalSpace.MetrizableSpace TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact639 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RadialMetric)))
theorem fact641 : PerfectlyNormalSpace TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact640 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RadialMetric)))
theorem fact642 : CompletelyNormalSpace TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact641 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RadialMetric)))
theorem fact643 : ParacompactSpace TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact640 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RadialMetric)))
theorem fact644 : T2Space TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact640 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RadialMetric)))
theorem fact645 : NormalSpace TopologyByExample.RadialMetric :=
  propLogic5 _ _ _ fact643 fact644 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RadialMetric)))
theorem fact646 : RegularSpace TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact640 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RadialMetric)))
theorem fact647 : R0Space TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact646 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.RadialMetric)))
theorem fact648 : CompletelyRegularSpace TopologyByExample.RadialMetric :=
  propLogic5 _ _ _ fact645 fact647 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RadialMetric)))
theorem fact649 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialMetric := inferInstance
theorem fact650 : PreconnectedSpace TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact649 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialMetric)))
theorem fact651 : ¬(∀ s : Set TopologyByExample.RadialMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic28 _ _ fact636 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.RadialMetric)) (h1 := h1))
theorem fact652 : ¬(LindelofSpace TopologyByExample.RadialMetric) :=
  propLogic4 _ _ fact651 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.RadialMetric)))
theorem fact653 : ¬(∀ S : Set (Set TopologyByExample.RadialMetric), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic19 _ _ _ fact643 fact652 (fun _ h2 ↦ «conditional_rule.paracompact-countable-chain-condition-implies-lindelof» (X := (TopologyByExample.RadialMetric)) (h2 := h2))
theorem fact654 : ¬(∀ s : Set TopologyByExample.RadialMetric, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic4 _ _ fact651 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.RadialMetric)) (h1 := h1))
theorem fact655 : ¬(CountablyCompactSpace TopologyByExample.RadialMetric) :=
  propLogic3 _ _ fact654 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.RadialMetric)))
theorem fact656 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact641 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialMetric)))
theorem fact657 : FirstCountableTopology TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact640 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RadialMetric)))
theorem fact658 : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact640 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.RadialMetric)))
theorem fact659 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact658 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.RadialMetric)))
theorem fact660 : T1Space TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact644 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RadialMetric)))
theorem fact661 : TopologyByExample.HasClosedPoint TopologyByExample.RadialMetric :=
  have _h1062 : Nonempty TopologyByExample.RadialMetric := inferInstance
  propLogic1 _ _ fact660 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialMetric)))
theorem fact662 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialMetric := TopologyByExample.RadialMetric.locallyArcConnectedSpace
theorem fact663 : LocallyPathConnectedSpace TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact662 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialMetric)))
theorem fact664 : LocallyConnectedSpace TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact663 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialMetric)))
theorem fact665 : ¬(SecondCountableTopology TopologyByExample.RadialMetric) :=
  propLogic4 _ _ fact652 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.RadialMetric)))
theorem fact666 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RadialMetric) :=
  propLogic4 _ _ fact653 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RadialMetric)))
theorem fact667 : ¬(SeqCompactSpace TopologyByExample.RadialMetric) :=
  propLogic22 _ _ _ fact640 fact638 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.RadialMetric)))
theorem fact668 : ¬(SigmaCompactSpace TopologyByExample.RadialMetric) :=
  propLogic4 _ _ fact652 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RadialMetric)))
theorem fact669 : T0Space TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact660 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialMetric)))
theorem fact670 : T25Space TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact659 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialMetric)))
theorem fact671 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_weaklyLocallyCompactSpace
theorem fact672 : ¬(CompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic3 _ _ fact671 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact673 : ¬(NormalSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_normalSpace
theorem fact674 : ¬(CompletelyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic3 _ _ fact673 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact675 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact676 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact677 : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic1 _ _ fact676 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact678 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_pseudocompactSpace
theorem fact679 : ¬(CountablyCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic3 _ _ fact678 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact680 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_countablyMetacompactSpace
theorem fact681 : ¬(DiscreteTopology TopologyByExample.RealsContinuumPower) :=
  propLogic3 _ _ fact671 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact682 : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_firstCountableTopology
theorem fact683 : T2Space TopologyByExample.RealsContinuumPower := inferInstance
theorem fact684 : T1Space TopologyByExample.RealsContinuumPower :=
  propLogic1 _ _ fact683 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact685 : TopologyByExample.HasClosedPoint TopologyByExample.RealsContinuumPower :=
  have _h1093 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  propLogic1 _ _ fact684 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact686 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic2 _ _ fact675 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact687 : ¬(LindelofSpace TopologyByExample.RealsContinuumPower) :=
  propLogic19 _ _ _ fact686 fact673 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact688 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact689 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic1 _ _ fact688 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact690 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact680 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact691 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact682 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact692 : ¬(ParacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic14 _ _ _ fact683 fact673 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact693 : ¬(PerfectlyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact674 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact694 : ¬(SecondCountableTopology TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact682 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact695 : TopologicalSpace.SeparableSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.separableSpace
theorem fact696 : ¬(SigmaCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic14 _ _ _ fact683 fact690 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact697 : T0Space TopologyByExample.RealsContinuumPower :=
  propLogic1 _ _ fact684 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact698 : ¬(TotallyDisconnectedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic6 _ _ _ fact677 fact681 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact699 : ¬(TotallySeparatedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact698 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact700 : T25Space TopologyByExample.RealsContinuumPower :=
  propLogic7 _ _ _ fact697 fact686 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact701 : ¬(ZeroDimensionalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic6 _ _ _ fact689 fact692 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact702 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
theorem fact703 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
theorem fact704 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic33 _ _ _ fact702 fact703 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2))
theorem fact705 : CompactSpace (Ultrafilter ℕ) := inferInstance
theorem fact706 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
theorem fact707 : T2Space (Ultrafilter ℕ) := inferInstance
theorem fact708 : TopologyByExample.RealcompactSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ _ fact705 fact707 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (Ultrafilter ℕ)))
theorem fact709 : CompletelyRegularSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact708 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (Ultrafilter ℕ)))
theorem fact710 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact705 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
theorem fact711 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
theorem fact712 : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact711 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)))
theorem fact713 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
theorem fact714 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic34 _ _ _ _ fact705 fact707 fact704 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Ultrafilter ℕ)))
theorem fact715 : NormalSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ _ fact705 fact707 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Ultrafilter ℕ)))
theorem fact716 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
theorem fact717 : ¬(TopologyByExample.UltraconnectedSpace (Ultrafilter ℕ)) :=
  propLogic6 _ _ _ fact705 fact716 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
theorem fact718 : ¬(TopologyByExample.StronglyConnectedSpace (Ultrafilter ℕ)) :=
  propLogic24 _ _ _ fact715 fact717 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (Ultrafilter ℕ)))
theorem fact719 : ¬(PreirreducibleSpace (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact718 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Ultrafilter ℕ)))
theorem fact720 : SigmaCompactSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact705 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Ultrafilter ℕ)))
theorem fact721 : LindelofSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact720 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Ultrafilter ℕ)))
theorem fact722 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic17 _ _ _ fact713 fact707 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)))
theorem fact723 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact722 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)))
theorem fact724 : ¬(LocallyConnectedSpace (Ultrafilter ℕ)) :=
  propLogic14 _ _ _ fact723 fact712 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (Ultrafilter ℕ)))
theorem fact725 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ _ fact713 fact707 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)))
theorem fact726 : TopologyByExample.TotallyPathDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact725 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (Ultrafilter ℕ)))
theorem fact727 : ¬(LocallyPathConnectedSpace (Ultrafilter ℕ)) :=
  propLogic11 _ _ _ fact726 fact712 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Ultrafilter ℕ)))
theorem fact728 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact705 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
theorem fact729 : RegularSpace (Ultrafilter ℕ) :=
  propLogic5 _ _ _ fact707 fact728 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
theorem fact730 : ¬(SecondCountableTopology (Ultrafilter ℕ)) :=
  propLogic4 _ _ fact714 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Ultrafilter ℕ)))
theorem fact731 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
theorem fact732 : T1Space (Ultrafilter ℕ) :=
  propLogic1 _ _ fact707 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Ultrafilter ℕ)))
theorem fact733 : T0Space (Ultrafilter ℕ) :=
  propLogic1 _ _ fact732 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Ultrafilter ℕ)))
theorem fact734 : T25Space (Ultrafilter ℕ) :=
  propLogic2 _ _ fact722 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Ultrafilter ℕ)))
theorem fact735 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic30 _ _ _ _ fact707 fact723 fact728 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared03
