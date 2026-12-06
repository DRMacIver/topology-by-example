/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CardinalityBoundCoverage
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 01 for explicit study spaces.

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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp0 := TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp1 := (TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp2 := (TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp3 := (TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp4 := TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp5 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp6 := (TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp7 := (ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp8 := (ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp9 := (ℕ → Bool) ⊕ (Ultrafilter ℕ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact0 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : ¬(Subsingleton Circle) :=
  propLogic2 (Finite Circle) (Subsingleton Circle) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (Circle)) : Finite Circle)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : ¬(Countable Circle) :=
  propLogic12 (TopologyByExample.ArcConnectedSpace Circle) (Countable Circle) (Subsingleton Circle) (fun _ _ ↦ («conditional_rule.countable-arc-connected-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact1 fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : T2Space Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Circle)) : T2Space Circle)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : FirstCountableTopology Circle :=
  propLogic17 (FirstCountableTopology Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (Circle)) : FirstCountableTopology Circle)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : Cardinal.mk Circle ≤ Cardinal.continuum :=
  propLogic27 (Cardinal.mk Circle ≤ Cardinal.continuum) (CompactSpace Circle) (FirstCountableTopology Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Circle)) : Cardinal.mk Circle ≤ Cardinal.continuum)) fact4 fact6 fact7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : CountablyCompactSpace Circle :=
  propLogic11 (CompactSpace Circle) (CountablyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Circle)) : CountablyCompactSpace Circle)) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)) : TopologyByExample.SigmaLocallyFiniteBase Circle)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : SecondCountableTopology Circle :=
  propLogic16 (CountablyCompactSpace Circle) (SecondCountableTopology Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)) : SecondCountableTopology Circle)) fact9 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogic11 (SecondCountableTopology Circle) (TopologyByExample.WeightAtMostContinuum Circle) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Circle)) : TopologyByExample.WeightAtMostContinuum Circle)) fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : TopologicalSpace.SeparableSpace Circle :=
  propLogic11 (SecondCountableTopology Circle) (TopologicalSpace.SeparableSpace Circle) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (Circle)) : TopologicalSpace.SeparableSpace Circle)) fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : TopologyByExample.DyadicSpace Circle :=
  propLogic16 (CompactSpace Circle) (TopologyByExample.DyadicSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)) : TopologyByExample.DyadicSpace Circle)) fact4 fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : ∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace Circle) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (Circle)) : ∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : FrechetUrysohnSpace Circle :=
  propLogic11 (FirstCountableTopology Circle) (FrechetUrysohnSpace Circle) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)) : FrechetUrysohnSpace Circle)) fact7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : SequentialSpace Circle :=
  propLogic11 (FrechetUrysohnSpace Circle) (SequentialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)) : SequentialSpace Circle)) fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : TopologyByExample.HereditarilySeparableSpace Circle :=
  propLogic17 (TopologyByExample.HereditarilySeparableSpace Circle) (SecondCountableTopology Circle) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (Circle)) : TopologyByExample.HereditarilySeparableSpace Circle)) fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic17 (TopologyByExample.CountablyTightSpace Circle) (TopologyByExample.HereditarilySeparableSpace Circle) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Circle)) : TopologyByExample.CountablyTightSpace Circle)) fact18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : TopologyByExample.RadialSpace Circle :=
  propLogic11 (FrechetUrysohnSpace Circle) (TopologyByExample.RadialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (Circle)) : TopologyByExample.RadialSpace Circle)) fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : SeqCompactSpace Circle :=
  propLogic39 (CountablyCompactSpace Circle) (SequentialSpace Circle) (SeqCompactSpace Circle) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)) : SeqCompactSpace Circle)) fact17 fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : TopologyByExample.HasNontrivialConvergentSequence Circle :=
  propLogic37 (TopologyByExample.DyadicSpace Circle) (Finite Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Circle)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence Circle)) fact14 fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : PerfectlyNormalSpace Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (PerfectlyNormalSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)) : PerfectlyNormalSpace Circle)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : CompletelyNormalSpace Circle :=
  propLogic17 (CompletelyNormalSpace Circle) (PerfectlyNormalSpace Circle) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)) : CompletelyNormalSpace Circle)) fact23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : ¬(TopologyByExample.ContainsBetaNat Circle) :=
  propLogic55 (CompletelyNormalSpace Circle) (TopologyByExample.ContainsBetaNat Circle) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (Circle)) : ¬(CompletelyNormalSpace Circle))) fact24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : TopologyByExample.HereditarilyParacompactSpace Circle :=
  propLogic17 (TopologyByExample.HereditarilyParacompactSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle)) : TopologyByExample.HereditarilyParacompactSpace Circle)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : ¬(DiscreteTopology Circle) :=
  propLogic12 (CompactSpace Circle) (DiscreteTopology Circle) (Finite Circle) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (Circle)) : Finite Circle)) fact4 fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic44 (DiscreteTopology Circle) (TopologyByExample.LocallyArcConnectedSpace Circle) (TopologyByExample.ScatteredSpace Circle) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)) : DiscreteTopology Circle)) fact27 fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic45 (CompactSpace Circle) (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (ZeroDimensionalSpace Circle) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)) : ∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) fact4 fact6 fact5 fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic11 (TopologyByExample.ArcConnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (Circle)) : TopologyByExample.PathPreconnectedSpace Circle)) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : PreconnectedSpace Circle :=
  propLogic17 (PreconnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (Circle)) : PreconnectedSpace Circle)) fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : ¬(PreirreducibleSpace Circle) :=
  propLogic46 (PreirreducibleSpace Circle) (Subsingleton Circle) (T2Space Circle) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact6 fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : ¬(ExtremallyDisconnected Circle) :=
  propLogic12 (PreconnectedSpace Circle) (ExtremallyDisconnected Circle) (PreirreducibleSpace Circle) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (Circle)) : PreirreducibleSpace Circle)) fact33 fact34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : RegularSpace Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (RegularSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (Circle)) : RegularSpace Circle)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : WeaklyLocallyCompactSpace Circle :=
  propLogic11 (CompactSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)) : WeaklyLocallyCompactSpace Circle)) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : CompletelyRegularSpace Circle :=
  propLogic15 (CompletelyRegularSpace Circle) (RegularSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle)) : CompletelyRegularSpace Circle)) fact36 fact37
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : ¬(TopologyByExample.FSpace Circle) :=
  propLogic47 (CompletelyRegularSpace Circle) (TopologyByExample.FSpace Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (Circle)) : ¬(TopologyByExample.HasNontrivialConvergentSequence Circle))) fact38 fact6 fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : TopologyByExample.EberleinCompactSpace Circle :=
  propLogic16 (CompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Circle)) : TopologyByExample.EberleinCompactSpace Circle)) fact4 fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : TopologyByExample.CorsonCompactSpace Circle :=
  propLogic17 (TopologyByExample.CorsonCompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (Circle)) : TopologyByExample.CorsonCompactSpace Circle)) fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : ¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicSquare.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)) : ∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : ¬(SecondCountableTopology TopologyByExample.LexicographicSquare) :=
  propLogic0 (SecondCountableTopology TopologyByExample.LexicographicSquare) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)) fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : ¬(Finite TopologyByExample.LexicographicSquare) :=
  propLogic0 (Finite TopologyByExample.LexicographicSquare) (SecondCountableTopology TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.LexicographicSquare)) : SecondCountableTopology TopologyByExample.LexicographicSquare)) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(Countable TopologyByExample.LexicographicSquare) :=
  propLogic0 (Countable TopologyByExample.LexicographicSquare) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.LexicographicSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)) fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.lexicographicSquare
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h1 := h1) : Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum)) fact47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : CompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h85 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (CompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicSquare)
    have h84 : CompactSpace TopologyByExample.LexicographicSquare := propLogic17 (CompactSpace TopologyByExample.LexicographicSquare) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) h85 fact49
    exact h84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h88 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
    have h87 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := propLogic11 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h88 fact49
    exact h87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : T2Space TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h89 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (T2Space TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicSquare)
    have h86 : T2Space TopologyByExample.LexicographicSquare := propLogic11 (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (T2Space TopologyByExample.LexicographicSquare) h89 fact51
    exact h86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare :=
  propLogic31 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (CompactSpace TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare)) fact50 fact52 fact48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicSquare)) : ∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare) :=
  propLogic5 (CompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare) (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare)) fact50 fact54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : FirstCountableTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : FrechetUrysohnSpace TopologyByExample.LexicographicSquare :=
  propLogic11 (FirstCountableTopology TopologyByExample.LexicographicSquare) (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicSquare)) : FrechetUrysohnSpace TopologyByExample.LexicographicSquare)) fact56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : SequentialSpace TopologyByExample.LexicographicSquare :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (SequentialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicSquare)) : SequentialSpace TopologyByExample.LexicographicSquare)) fact57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare) (SequentialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare)) fact58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare)) fact57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : CountablyCompactSpace TopologyByExample.LexicographicSquare :=
  propLogic11 (CompactSpace TopologyByExample.LexicographicSquare) (CountablyCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicSquare)) : CountablyCompactSpace TopologyByExample.LexicographicSquare)) fact50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : SeqCompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h106 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicSquare) → (SeqCompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicSquare := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicSquare)
    have h103 : SeqCompactSpace TopologyByExample.LexicographicSquare := propLogic39 (CountablyCompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicSquare) h106 fact51 fact61
    exact h103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : T1Space TopologyByExample.LexicographicSquare :=
  propLogic17 (T1Space TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicSquare)) : T1Space TopologyByExample.LexicographicSquare)) fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicSquare) := TopologyByExample.LexicographicSquare.not_totallyPathDisconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicSquare) :=
  propLogic0 (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicSquare) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicSquare)) fact64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare :=
  propLogic62 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicSquare) (T1Space TopologyByExample.LexicographicSquare) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicSquare)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicSquare)) fact63 fact65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) :=
  propLogic55 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)) : ¬(Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum))) fact48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : SigmaCompactSpace TopologyByExample.LexicographicSquare :=
  propLogic11 (CompactSpace TopologyByExample.LexicographicSquare) (SigmaCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicSquare)) : SigmaCompactSpace TopologyByExample.LexicographicSquare)) fact50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : LindelofSpace TopologyByExample.LexicographicSquare :=
  propLogic17 (LindelofSpace TopologyByExample.LexicographicSquare) (SigmaCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicSquare)) : LindelofSpace TopologyByExample.LexicographicSquare)) fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicSquare) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)) : ∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicSquare) :=
  propLogic44 (HereditarilyLindelofSpace TopologyByExample.LexicographicSquare) (LindelofSpace TopologyByExample.LexicographicSquare) (PerfectlyNormalSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicSquare)) : HereditarilyLindelofSpace TopologyByExample.LexicographicSquare)) fact69 fact70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h124 : (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicSquare := h1
      let : FirstCountableTopology TopologyByExample.LexicographicSquare := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
    have h123 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := propLogic56 (CompactSpace TopologyByExample.LexicographicSquare) (FirstCountableTopology TopologyByExample.LexicographicSquare) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h124 fact50 fact51 fact56
    exact h123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h126 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
    have h125 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := propLogic17 (CompletelyNormalSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h126 fact51
    exact h125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)) fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ParacompactSpace TopologyByExample.LexicographicSquare :=
  propLogic11 (CompactSpace TopologyByExample.LexicographicSquare) (ParacompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LexicographicSquare)) : ParacompactSpace TopologyByExample.LexicographicSquare)) fact50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : LocallyConnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instLocallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : PreconnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instConnectedSpace.toPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) := TopologyByExample.LexicographicSquare.not_pathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) :=
  propLogic80 (PreconnectedSpace TopologyByExample.LexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare)) fact77 fact78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicSquare) :=
  propLogic5 (LocallyConnectedSpace TopologyByExample.LexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) (ZeroDimensionalSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.LexicographicSquare)) : LocallyPathConnectedSpace TopologyByExample.LexicographicSquare)) fact76 fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare) :=
  propLogic22 (ParacompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (ZeroDimensionalSpace TopologyByExample.LexicographicSquare) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.LexicographicSquare)) : ZeroDimensionalSpace TopologyByExample.LexicographicSquare)) fact75 fact52 fact80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : ¬(PreirreducibleSpace TopologyByExample.LexicographicSquare) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)) : ∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicSquare) :=
  propLogic12 (PreconnectedSpace TopologyByExample.LexicographicSquare) (ExtremallyDisconnected TopologyByExample.LexicographicSquare) (PreirreducibleSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.LexicographicSquare)) : PreirreducibleSpace TopologyByExample.LexicographicSquare)) fact77 fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicSquare) :=
  propLogic63 (CompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) (TopologyByExample.FSpace TopologyByExample.LexicographicSquare) (Finite TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.LexicographicSquare)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare)) fact50 fact52 fact45 fact67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) := by
  have h145 : (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) → (PreconnectedSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicSquare
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare := h1
    let : PreconnectedSpace TopologyByExample.LexicographicSquare := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)
  have h144 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) := propLogic90 (PreconnectedSpace TopologyByExample.LexicographicSquare) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) h145 fact77 fact51 fact43
  exact h144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare)) fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)) : ∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic0 (SecondCountableTopology TopologyByExample.OmegaOne) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)) : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne)) fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : ¬(SecondCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OmegaOne)) : ((SecondCountableTopology (OnePoint TopologyByExample.OmegaOne)) → (SecondCountableTopology TopologyByExample.OmegaOne)))) fact89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : ¬(SecondCountableTopology (sp7)) :=
  have _h155 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((SecondCountableTopology (sp7)) → (SecondCountableTopology (OnePoint TopologyByExample.OmegaOne))))) fact90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ¬(Finite (sp7)) :=
  propLogic0 (Finite (sp7)) (SecondCountableTopology (sp7)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp7)) : SecondCountableTopology (sp7))) fact91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(Countable (sp7)) :=
  have _h159 : Nonempty (ℕ → Bool) := inferInstance
  have _h160 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic91 _ _ _ ((«conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (Countable (sp7)) ↔ (Countable (ℕ → Bool)) ∧ (Countable (OnePoint TopologyByExample.OmegaOne)))) fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1) : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum)) fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic92 (Cardinal.mk (sp7) ≤ Cardinal.continuum) (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) (h1 := h1) (h2 := h2) : Cardinal.mk (sp7) ≤ Cardinal.continuum)) fact96 fact97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : Finite Bool :=
  have h171 : Finite Bool := inferInstance
  let : Finite Bool := h171
  (by
    let X := Bool
    let h_finite := h171
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : SecondCountableTopology Bool :=
  propLogic11 (Finite Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (Bool)) : SecondCountableTopology Bool)) fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic11 (SecondCountableTopology Bool) (TopologyByExample.WeightAtMostContinuum Bool) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum Bool)) fact100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic11 (TopologyByExample.WeightAtMostContinuum Bool) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum (ℕ → Bool))) fact101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic29 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)) : ((CompactSpace (OnePoint TopologyByExample.OmegaOne)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h180 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h179 : T2Space TopologyByExample.OmegaOne := propLogic11 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) h180 fact104
    exact h179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic30 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)) : ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (T2Space TopologyByExample.OmegaOne)) ∧ ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne)) ∧ ((T2Space TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (T2Space (OnePoint TopologyByExample.OmegaOne))))) fact105 fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne) :=
  propLogic31 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (T2Space (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne))) fact103 fact107 fact97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic92 (TopologyByExample.WeightAtMostContinuum (sp7)) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : TopologyByExample.WeightAtMostContinuum (sp7))) fact102 fact108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OmegaOne)) : ((PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) → (PerfectlyNormalSpace TopologyByExample.OmegaOne)))) fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)) (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OmegaOne)) : PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne))) fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  have _h189 : Nonempty (ℕ → Bool) := inferInstance
  have _h190 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic93 _ _ _ ((«conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologicalSpace.MetrizableSpace (sp7)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)))) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic33 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OmegaOne)) : (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne))) fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  have _h195 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologicalSpace.SeparableSpace (sp7)) → (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne))))) fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic33 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OmegaOne)) : (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h200 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : T1Space TopologyByExample.OmegaOne :=
  propLogic17 (T1Space TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)) : T1Space TopologyByExample.OmegaOne)) fact105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic17 (CountablyCompactSpace TopologyByExample.OmegaOne) (∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s)) (fun h1 ↦ («conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1) : CountablyCompactSpace TopologyByExample.OmegaOne)) fact119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic34 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (LindelofSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)) : CompactSpace TopologyByExample.OmegaOne)) fact120 fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic35 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)) : ((T1Space TopologyByExample.OmegaOne) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) → (LindelofSpace TopologyByExample.OmegaOne)))) fact118 fact122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(FirstCountableTopology (sp7)) :=
  have _h211 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((FirstCountableTopology (sp7)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))))) fact123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (Bool)) : TopologicalSpace.MetrizableSpace Bool)) fact125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : T2Space Bool :=
  propLogic11 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Bool)) : T2Space Bool)) fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : T1Space Bool :=
  propLogic17 (T1Space Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (Bool)) : T1Space Bool)) fact127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : T1Space (ℕ → Bool) :=
  propLogic86 _ _ ((«conditional_rule.countable-power-t1» (X := (Bool)) : (T1Space (ℕ → Bool)) ↔ (T1Space Bool))) fact128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h225 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h224 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogic36 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) h225 fact130 fact123
  exact h224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : CompactSpace Bool :=
  propLogic17 (CompactSpace Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (Bool)) : CompactSpace Bool)) fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : Countable Bool :=
  propLogic17 (Countable Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Bool)) : Countable Bool)) fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : SeqCompactSpace Bool :=
  propLogic50 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)) : SeqCompactSpace Bool)) fact132 fact133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : SeqCompactSpace (ℕ → Bool) :=
  propLogic86 _ _ ((«conditional_rule.countable-power-sequentially-compact» (X := (Bool)) : (SeqCompactSpace (ℕ → Bool)) ↔ (SeqCompactSpace Bool))) fact134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(Finite (ℕ → Bool)) :=
  propLogic2 (Countable (ℕ → Bool)) (Finite (ℕ → Bool)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (ℕ → Bool)) : Countable (ℕ → Bool))) fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic25 (Finite (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool))) fact135 fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  propLogic94 _ _ _ _ _ _ _ ((«conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((T1Space (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.RadialSpace (sp7)) → (TopologyByExample.CountablyTightSpace (ℕ → Bool))) ∧ ((T1Space (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.RadialSpace (sp7)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne))))) fact129 fact131 fact137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic0 (FrechetUrysohnSpace (sp7)) (TopologyByExample.RadialSpace (sp7)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp7)) : TopologyByExample.RadialSpace (sp7))) fact138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(SequentialSpace (sp7)) :=
  have _h241 : Nonempty (ℕ → Bool) := inferInstance
  have _h242 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic95 _ _ _ ((«conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((SequentialSpace (sp7)) → (SequentialSpace (ℕ → Bool))) ∧ ((SequentialSpace (sp7)) → (SequentialSpace (OnePoint TopologyByExample.OmegaOne))))) fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  have _h245 : Nonempty (ℕ → Bool) := inferInstance
  have _h246 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic95 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.CountablyTightSpace (sp7)) → (TopologyByExample.CountablyTightSpace (ℕ → Bool))) ∧ ((TopologyByExample.CountablyTightSpace (sp7)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne))))) fact131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : SeqCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic40 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)) : ((FirstCountableTopology TopologyByExample.OmegaOne) → (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne))))) fact143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : SeqCompactSpace (sp7) :=
  propLogic92 (SeqCompactSpace (sp7)) (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne)) (SeqCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : SeqCompactSpace (sp7))) fact135 fact144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h253 : Nonempty (ℕ → Bool) := inferInstance
  have _h254 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic96 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp7))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.HasNontrivialConvergentSequence (sp7))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp7)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne))))) fact137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : T2Space (ℕ → Bool) :=
  propLogic86 _ _ ((«conditional_rule.countable-power-t2» (X := (Bool)) : (T2Space (ℕ → Bool)) ↔ (T2Space Bool))) fact127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : T2Space (sp7) :=
  propLogic92 (T2Space (sp7)) (T2Space (OnePoint TopologyByExample.OmegaOne)) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : T2Space (sp7))) fact147 fact107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic42 (TopologyByExample.ContainsBetaNat (sp7)) (SeqCompactSpace (sp7)) (T2Space (sp7)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp7)) : ¬(SeqCompactSpace (sp7)))) fact148 fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : ¬(PerfectlyNormalSpace (sp7)) :=
  have _h263 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((PerfectlyNormalSpace (sp7)) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne))))) fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic34 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (ParacompactSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)) : CompactSpace TopologyByExample.OmegaOne)) fact120 fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OmegaOne)) : ((TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) → (ParacompactSpace TopologyByExample.OmegaOne)))) fact151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  have _h270 : Nonempty (ℕ → Bool) := inferInstance
  have _h271 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic95 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HereditarilyParacompactSpace (sp7)) → (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp7)) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne))))) fact152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : FirstCountableTopology Bool :=
  propLogic17 (FirstCountableTopology Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (Bool)) : FirstCountableTopology Bool)) fact100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : FirstCountableTopology (ℕ → Bool) :=
  propLogic86 _ _ ((«conditional_rule.countable-power-first-countable» (X := (Bool)) : (FirstCountableTopology (ℕ → Bool)) ↔ (FirstCountableTopology Bool))) fact154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(Subsingleton Bool) :=
  have h280 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h280
  (by
    let X := Bool
    let h_nontrivial := h280
    exact (not_subsingleton X))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic97 _ _ ((«conditional_rule.countable-power-discrete» (X := (Bool)) : ((DiscreteTopology (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (DiscreteTopology (ℕ → Bool))))) fact156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic98 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((T1Space (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) → (CompletelyNormalSpace (sp7)) → (PerfectlyNormalSpace (ℕ → Bool)) ∨ (DiscreteTopology (OnePoint TopologyByExample.OmegaOne))) ∧ ((T1Space (ℕ → Bool)) → (FirstCountableTopology (ℕ → Bool)) → (CompletelyNormalSpace (sp7)) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) ∨ (DiscreteTopology (ℕ → Bool))))) fact111 fact129 fact155 fact157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.OmegaOne)) : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne)) fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic33 _ _ ((«conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.OmegaOne)) : (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne))) fact159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  have _h288 : Nonempty (ℕ → Bool) := inferInstance
  have _h289 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic95 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HereditarilySeparableSpace (sp7)) → (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp7)) → (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne))))) fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic97 _ _ ((«conditional_rule.countable-power-scattered» (X := (Bool)) : ((TopologyByExample.ScatteredSpace (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (TopologyByExample.ScatteredSpace (ℕ → Bool))))) fact156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h294 : Nonempty (ℕ → Bool) := inferInstance
  have _h295 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic91 _ _ _ ((«conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.ScatteredSpace (sp7)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)))) fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ZeroDimensionalSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)) : ZeroDimensionalSpace Bool)) fact125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic86 _ _ ((«conditional_rule.countable-power-zero-dimensional» (X := (Bool)) : (ZeroDimensionalSpace (ℕ → Bool)) ↔ (ZeroDimensionalSpace Bool))) fact164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic50 (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)) : TotallyDisconnectedSpace TopologyByExample.OmegaOne)) fact166 fact118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic51 (T2Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) (ZeroDimensionalSpace TopologyByExample.OmegaOne) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)) : ZeroDimensionalSpace TopologyByExample.OmegaOne)) fact105 fact167 fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic70 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)) : ((ZeroDimensionalSpace TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne))))) fact168 fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : ZeroDimensionalSpace (sp7) :=
  propLogic92 (ZeroDimensionalSpace (sp7)) (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne)) (ZeroDimensionalSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ZeroDimensionalSpace (sp7))) fact165 fact169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic34 (Finite (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)) : Finite (ℕ → Bool))) fact135 fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic46 (ExtremallyDisconnected (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)) : TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool))) fact147 fact171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : ¬(ExtremallyDisconnected (sp7)) :=
  have _h314 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((ExtremallyDisconnected (sp7)) → (ExtremallyDisconnected (ℕ → Bool))))) fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : CompletelyRegularSpace Bool :=
  propLogic17 (CompletelyRegularSpace Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)) : CompletelyRegularSpace Bool)) fact164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic86 _ _ ((«conditional_rule.countable-power-completely-regular» (X := (Bool)) : (CompletelyRegularSpace (ℕ → Bool)) ↔ (CompletelyRegularSpace Bool))) fact174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic47 (CompletelyRegularSpace (ℕ → Bool)) (TopologyByExample.FSpace (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)))) fact175 fact147 fact137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h323 : Nonempty (ℕ → Bool) := inferInstance
  have _h324 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic99 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.FSpace (sp7)) → (TopologyByExample.FSpace (ℕ → Bool))) ∧ ((TopologyByExample.FSpace (sp7)) → (TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne))))) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h327 : (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (CompletelyNormalSpace (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp7))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp7))
  have h326 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic2 (CompletelyNormalSpace (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) h327 fact158
  exact h326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : ¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic2 (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (OnePoint TopologyByExample.OmegaOne)) : ∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  have _h331 : Nonempty (ℕ → Bool) := inferInstance
  have _h332 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic93 _ _ _ ((«conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.DyadicSpace (sp7)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)))) fact179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (SequentialSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OmegaOne)) : SequentialSpace (OnePoint TopologyByExample.OmegaOne))) fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne)) : FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne))) fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne)) : TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne))) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  have _h341 : Nonempty (ℕ → Bool) := inferInstance
  have _h342 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic93 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.EberleinCompactSpace (sp7)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  have _h345 : Nonempty (ℕ → Bool) := inferInstance
  have _h346 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic93 _ _ _ ((«conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.CorsonCompactSpace (sp7)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : ¬(PreconnectedSpace Bool) :=
  propLogic67 (PreconnectedSpace Bool) (DiscreteTopology Bool) (Subsingleton Bool) (fun _ _ ↦ («conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)) : Subsingleton Bool)) fact125 fact156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic85 _ _ ((«conditional_rule.countable-power-connected» (X := (Bool)) : (PreconnectedSpace (ℕ → Bool)) ↔ (PreconnectedSpace Bool))) fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : ¬(PreconnectedSpace (sp7)) :=
  have _h353 : Nonempty (ℕ → Bool) := inferInstance
  have _h354 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic91 _ _ _ ((«conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (PreconnectedSpace (sp7)) ↔ (PreconnectedSpace (ℕ → Bool)) ∧ (PreconnectedSpace (OnePoint TopologyByExample.OmegaOne)))) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : CompactSpace (ℕ → Bool) :=
  propLogic86 _ _ ((«conditional_rule.countable-power-compact» (X := (Bool)) : (CompactSpace (ℕ → Bool)) ↔ (CompactSpace Bool))) fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : CompactSpace (sp7) :=
  propLogic92 (CompactSpace (sp7)) (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (CompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : CompactSpace (sp7))) fact189 fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ¬(SecondCountableTopology (sp5)) :=
  have _h364 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic1 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((SecondCountableTopology (sp5)) → (SecondCountableTopology TopologyByExample.FortTwoToC.Space)))) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : ¬(Finite (sp5)) :=
  propLogic0 (Finite (sp5)) (SecondCountableTopology (sp5)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp5)) : SecondCountableTopology (sp5))) fact193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space)) fact195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)) : T2Space TopologyByExample.FortTwoToC.Space)) fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space)) fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space)) fact198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CompactSpace TopologyByExample.FortTwoToC.Space)) fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact200 fact197 fact191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic60 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact197 fact199 fact201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (Countable TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(Countable (sp5)) :=
  have _h384 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h385 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic100 _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : (Countable (sp5)) ↔ (Countable TopologyByExample.FortTwoToC.Space) ∧ (Countable TopologyByExample.FortTwoToC.Space))) fact203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  have _h388 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h389 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic100 _ _ ((«conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : (Cardinal.mk (sp5) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum))) fact201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  have _h392 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h393 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic100 _ _ ((«conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.WeightAtMostContinuum (sp5)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space))) fact191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact200 fact197 fact201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h400 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h401 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic100 _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologicalSpace.MetrizableSpace (sp5)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space))) fact208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have _h404 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic1 _ _ ((«conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologicalSpace.SeparableSpace (sp5)) → (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)))) fact202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic56 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) : SeqCompactSpace TopologyByExample.FortTwoToC.Space)) fact200 fact197 fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic101 (CompactSpace TopologyByExample.FortTwoToC.Space) (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h4 := h4) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact200 fact197 fact212 fact191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h411 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(FirstCountableTopology (sp5)) :=
  have _h414 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic1 _ _ ((«conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((FirstCountableTopology (sp5)) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space)))) fact207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : TopologyByExample.CorsonCompactSpace (sp5) :=
  propLogic102 (TopologyByExample.CorsonCompactSpace (sp5)) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CorsonCompactSpace (sp5))) fact196 fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : FrechetUrysohnSpace (sp5) :=
  propLogic11 (TopologyByExample.CorsonCompactSpace (sp5)) (FrechetUrysohnSpace (sp5)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp5)) : FrechetUrysohnSpace (sp5))) fact216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : SequentialSpace (sp5) :=
  propLogic11 (FrechetUrysohnSpace (sp5)) (SequentialSpace (sp5)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (sp5)) : SequentialSpace (sp5))) fact217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)) : SequentialSpace TopologyByExample.FortTwoToC.Space)) fact198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space)) fact219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic103 _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((CompactSpace TopologyByExample.FortTwoToC.Space) → (T2Space TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace (sp5))) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (T2Space TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace (sp5))))) fact200 fact197 fact220 fact220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : TopologyByExample.RadialSpace (sp5) :=
  propLogic11 (FrechetUrysohnSpace (sp5)) (TopologyByExample.RadialSpace (sp5)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)) : TopologyByExample.RadialSpace (sp5))) fact217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : SeqCompactSpace (sp5) :=
  propLogic102 (SeqCompactSpace (sp5)) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : SeqCompactSpace (sp5))) fact212 fact212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (Finite TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic25 (Finite TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space)) fact212 fact224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h437 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h438 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic104 _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp5)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space)))) fact225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : T2Space (sp5) :=
  propLogic102 (T2Space (sp5)) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : T2Space (sp5))) fact197 fact197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic42 (TopologyByExample.ContainsBetaNat (sp5)) (SeqCompactSpace (sp5)) (T2Space (sp5)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)) : ¬(SeqCompactSpace (sp5)))) fact227 fact223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (CompactSpace TopologyByExample.FortTwoToC.Space) (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CountablyCompactSpace TopologyByExample.FortTwoToC.Space)) fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact229 fact207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h449 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((PerfectlyNormalSpace (sp5)) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)))) fact230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic17 (T1Space TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)) : T1Space TopologyByExample.FortTwoToC.Space)) fact197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic105 _ _ _ _ _ ((«conditional_rule.product-completely-normal-compact-t1-infinite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((CompactSpace TopologyByExample.FortTwoToC.Space) → (T1Space TopologyByExample.FortTwoToC.Space) → (CompletelyNormalSpace (sp5)) → (Finite TopologyByExample.FortTwoToC.Space) ∨ (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (T1Space TopologyByExample.FortTwoToC.Space) → (CompletelyNormalSpace (sp5)) → (Finite TopologyByExample.FortTwoToC.Space) ∨ (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)))) fact200 fact232 fact224 fact230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic21 (CompletelyNormalSpace (sp5)) (TopologyByExample.HereditarilyParacompactSpace (sp5)) (T2Space (sp5)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp5)) : CompletelyNormalSpace (sp5))) fact227 fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h460 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h461 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic106 _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp5)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp5)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space)))) fact235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : TopologyByExample.ScatteredSpace (sp5) :=
  propLogic102 (TopologyByExample.ScatteredSpace (sp5)) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-scattered.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.ScatteredSpace (sp5))) fact211 fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (ParacompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) : ParacompactSpace TopologyByExample.FortTwoToC.Space)) fact238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic107 (ParacompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space)) fact239 fact197 fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ZeroDimensionalSpace (sp5) :=
  propLogic102 (ZeroDimensionalSpace (sp5)) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ZeroDimensionalSpace (sp5))) fact240 fact240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic34 (Finite TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)) : Finite TopologyByExample.FortTwoToC.Space)) fact212 fact224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) :=
  propLogic46 (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space)) fact197 fact242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h476 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((ExtremallyDisconnected (sp5)) → (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space)))) fact243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space)) fact240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic47 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space))) fact245 fact197 fact225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h483 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h484 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic106 _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.FSpace (sp5)) → (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space)) ∧ ((TopologyByExample.FSpace (sp5)) → (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space)))) fact246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h488 : (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
  have h487 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic64 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) h488 fact220 fact207
  exact h487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h489 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h490 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic108 _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((CompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)))) fact200 fact248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FortTwoToC.Space)) : ∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h495 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h496 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic100 _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.DyadicSpace (sp5)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space))) fact250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : TopologyByExample.EberleinCompactSpace (sp5) :=
  propLogic102 (TopologyByExample.EberleinCompactSpace (sp5)) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.EberleinCompactSpace (sp5))) fact195 fact195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(IndiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic46 (PreconnectedSpace TopologyByExample.FortTwoToC.Space) (IndiscreteTopology TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FortTwoToC.Space)) : IndiscreteTopology TopologyByExample.FortTwoToC.Space)) fact240 fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : ¬(PreconnectedSpace (sp5)) :=
  have _h505 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h506 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic100 _ _ ((«conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : (PreconnectedSpace (sp5)) ↔ (PreconnectedSpace TopologyByExample.FortTwoToC.Space) ∧ (PreconnectedSpace TopologyByExample.FortTwoToC.Space))) fact254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : CompactSpace (sp5) :=
  propLogic102 (CompactSpace (sp5)) (CompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)) : CompactSpace (sp5))) fact200 fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : ¬(∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicIntervalCantor.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : ∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : ¬(SecondCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : ¬(SecondCountableTopology (sp1)) :=
  have _h516 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic1 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((SecondCountableTopology (sp1)) → (SecondCountableTopology TopologyByExample.LexicographicIntervalCantor.Space)))) fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ¬(Finite (sp1)) :=
  propLogic0 (Finite (sp1)) (SecondCountableTopology (sp1)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp1)) : SecondCountableTopology (sp1))) fact260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : ¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.ConnectedLexicographicCubeKappa.not_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : ¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space < Cardinal.continuum) :=
  propLogic2 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space < Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (h1 := h1) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : ¬(Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic2 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space < Cardinal.continuum) (Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space < Cardinal.continuum)) fact263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ¬(Countable (sp1)) :=
  have _h524 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h525 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic93 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : (Countable (sp1)) ↔ (Countable TopologyByExample.LexicographicIntervalCantor.Space) ∧ (Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  have _h528 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h529 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic93 _ _ _ ((«conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : (Cardinal.mk (sp1) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum))) fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic92 (TopologyByExample.WeightAtMostContinuum (sp1)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : TopologyByExample.WeightAtMostContinuum (sp1))) fact267 fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : ¬(FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact270 fact271 fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h538 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h539 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic93 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have _h542 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic1 _ _ ((«conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((TopologicalSpace.SeparableSpace (sp1)) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)))) fact258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h545 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(FirstCountableTopology (sp1)) :=
  have _h548 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  propLogic1 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((FirstCountableTopology (sp1)) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) fact272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : T2Space TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : T1Space TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic17 (T1Space TopologyByExample.LexicographicIntervalCantor.Space) (T2Space TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : T1Space TopologyByExample.LexicographicIntervalCantor.Space)) fact278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : ∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.ConnectedLexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
  have h555 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h554 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := propLogic36 (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) h555 fact280 fact272
  exact h554
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic94 _ _ _ _ _ _ _ ((«conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((T1Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.RadialSpace (sp1)) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ ((T1Space TopologyByExample.LexicographicIntervalCantor.Space) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) → (TopologyByExample.RadialSpace (sp1)) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) fact279 fact281 fact282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic0 (FrechetUrysohnSpace (sp1)) (TopologyByExample.RadialSpace (sp1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)) : TopologyByExample.RadialSpace (sp1))) fact283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : ¬(SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic76 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact271 fact268 fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : ¬(SequentialSpace (sp1)) :=
  have _h561 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h562 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic95 _ _ _ ((«conditional_rule.product-sequential-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((SequentialSpace (sp1)) → (SequentialSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ ((SequentialSpace (sp1)) → (SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) fact285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  have _h565 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h566 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic95 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((TopologyByExample.CountablyTightSpace (sp1)) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ ((TopologyByExample.CountablyTightSpace (sp1)) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) fact281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder := TopologyByExample.LexicographicIntervalCantor.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : CompactSpace TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic11 (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h572 : (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h569 : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic39 (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) h572 fact288 fact290
    exact h569
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic11 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h576 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h573 : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic39 (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) h576 fact280 fact292
    exact h573
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : SeqCompactSpace (sp1) :=
  propLogic92 (SeqCompactSpace (sp1)) (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : SeqCompactSpace (sp1))) fact291 fact293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h579 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h580 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic109 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp1)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) fact295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : T2Space (sp1) :=
  propLogic92 (T2Space (sp1)) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : T2Space (sp1))) fact278 fact271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic42 (TopologyByExample.ContainsBetaNat (sp1)) (SeqCompactSpace (sp1)) (T2Space (sp1)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp1)) : ¬(SeqCompactSpace (sp1)))) fact297 fact294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic11 (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic17 (LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) (SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : ∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic44 (HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) (LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) (PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact300 fact301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ¬(PerfectlyNormalSpace (sp1)) :=
  have _h595 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((PerfectlyNormalSpace (sp1)) → (PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)))) fact302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
  have h599 : (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h598 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := propLogic110 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) h599 fact270 fact280 fact272
  exact h598
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  have _h600 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h601 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic95 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) fact304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact292 fact272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space) := TopologyByExample.LexicographicIntervalCantor.not_scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(DiscreteTopology TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic0 (DiscreteTopology TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic98 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((T1Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (CompletelyNormalSpace (sp1)) → (PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) ∨ (DiscreteTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ ((T1Space TopologyByExample.LexicographicIntervalCantor.Space) → (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) → (CompletelyNormalSpace (sp1)) → (PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∨ (DiscreteTopology TopologyByExample.LexicographicIntervalCantor.Space)))) fact306 fact279 fact307 fact309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h613 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h612 : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic11 (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) h613 fact280
    exact h612
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic60 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact271 fact311 fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  have _h616 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h617 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic95 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp1)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp1)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic21 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact268 fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h622 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h623 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic93 _ _ _ ((«conditional_rule.product-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h628 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h627 : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic39 (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) h628 fact280 fact317
    exact h627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic5 (LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact318 fact306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h630 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h631 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic93 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : (ZeroDimensionalSpace (sp1)) ↔ (ZeroDimensionalSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic55 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space))) fact282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic46 (ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space) (T2Space TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact278 fact321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(ExtremallyDisconnected (sp1)) :=
  have _h638 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((ExtremallyDisconnected (sp1)) → (ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space)))) fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : TopologyByExample.RealcompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic16 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.RealcompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : TopologyByExample.RealcompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact270 fact271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : CompletelyRegularSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.RealcompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : CompletelyRegularSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ¬(TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic47 (CompletelyRegularSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact325 fact271 fact295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h647 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h648 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic95 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ((TopologyByExample.FSpace (sp1)) → (TopologyByExample.FSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ ((TopologyByExample.FSpace (sp1)) → (TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) fact326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h651 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (CompletelyNormalSpace (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp1))
  have h650 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic2 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) h651 fact310
  exact h650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h655 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h654 : ¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic36 (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) h655 fact280 fact272
  exact h654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : ∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  have _h657 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h658 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic93 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : (TopologyByExample.DyadicSpace (sp1)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic21 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact268 fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) fact332
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  have _h665 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h666 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic93 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : (TopologyByExample.EberleinCompactSpace (sp1)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  have _h669 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h670 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic93 _ _ _ ((«conditional_rule.product-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : (TopologyByExample.CorsonCompactSpace (sp1)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact332
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(PreconnectedSpace TopologyByExample.LexicographicIntervalCantor.Space) := TopologyByExample.LexicographicIntervalCantor.not_preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ¬(PreconnectedSpace (sp1)) :=
  have _h673 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h674 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic91 _ _ _ ((«conditional_rule.product-connected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : (PreconnectedSpace (sp1)) ↔ (PreconnectedSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space))) fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : CompactSpace (sp1) :=
  propLogic92 (CompactSpace (sp1)) (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) : CompactSpace (sp1))) fact289 fact270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(Finite (sp8)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (Finite (sp8)) ↔ (Finite (ℕ → Bool)) ∧ (Finite (OnePoint TopologyByExample.OmegaOne)))) fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologicalSpace.SeparableSpace (sp8)) ↔ (TopologicalSpace.SeparableSpace (ℕ → Bool)) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)))) fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(Countable (sp8)) :=
  propLogic0 (Countable (sp8)) (TopologicalSpace.SeparableSpace (sp8)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp8)) : TopologicalSpace.SeparableSpace (sp8))) fact340
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic111 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (Cardinal.mk (sp8) ≤ Cardinal.continuum) ↔ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum))) fact96 fact97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic111 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.WeightAtMostContinuum (sp8)) ↔ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)))) fact102 fact108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologicalSpace.MetrizableSpace (sp8)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)))) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : ¬(FirstCountableTopology (sp8)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (FirstCountableTopology (sp8)) ↔ (FirstCountableTopology (ℕ → Bool)) ∧ (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)))) fact123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (FrechetUrysohnSpace (sp8)) ↔ (FrechetUrysohnSpace (ℕ → Bool)) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)))) fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ¬(SequentialSpace (sp8)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (SequentialSpace (sp8)) ↔ (SequentialSpace (ℕ → Bool)) ∧ (SequentialSpace (OnePoint TopologyByExample.OmegaOne)))) fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.CountablyTightSpace (sp8)) ↔ (TopologyByExample.CountablyTightSpace (ℕ → Bool)) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)))) fact131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h702 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h701 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic11 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) h702 fact350
    exact h701
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := by
  first
  | infer_instance
  |
    have h704 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) := by
      clear * - 
      let X : Type _ := OnePoint TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
    have h703 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := propLogic11 (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) h704 fact130
    exact h703
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : TopologyByExample.RadialSpace (sp8) :=
  propLogic111 _ _ _ ((«conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.RadialSpace (sp8)) ↔ (TopologyByExample.RadialSpace (ℕ → Bool)) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)))) fact351 fact352
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : SeqCompactSpace (sp8) :=
  propLogic111 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (SeqCompactSpace (sp8)) ↔ (SeqCompactSpace (ℕ → Bool)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact135 fact144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic96 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp8))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.HasNontrivialConvergentSequence (sp8))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp8)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne))))) fact137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h713 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h712 : CompletelyNormalSpace (ℕ → Bool) := propLogic17 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) h713 fact350
    exact h712
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic55 (CompletelyNormalSpace (ℕ → Bool)) (TopologyByExample.ContainsBetaNat (ℕ → Bool)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)) : ¬(CompletelyNormalSpace (ℕ → Bool)))) fact356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic55 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) : ¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum))) fact97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic112 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.ContainsBetaNat (ℕ → Bool)) → (TopologyByExample.ContainsBetaNat (sp8))) ∧ ((TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.ContainsBetaNat (sp8))) ∧ ((TopologyByExample.ContainsBetaNat (sp8)) → (TopologyByExample.ContainsBetaNat (ℕ → Bool)) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne))))) fact357 fact358
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (PerfectlyNormalSpace (sp8)) ↔ (PerfectlyNormalSpace (ℕ → Bool)) ∧ (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)))) fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.HereditarilyParacompactSpace (sp8)) ↔ (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h725 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h724 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic17 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) h725 fact104
    exact h724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic113 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OmegaOne)) : ((CompletelyNormalSpace TopologyByExample.OmegaOne) → (T2Space TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne))))) fact362 fact105 fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : CompletelyNormalSpace (sp8) :=
  propLogic111 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (CompletelyNormalSpace (sp8)) ↔ (CompletelyNormalSpace (ℕ → Bool)) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne)))) fact356 fact363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.HereditarilySeparableSpace (sp8)) ↔ (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne)))) fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.ScatteredSpace (sp8)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)))) fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : ZeroDimensionalSpace (sp8) :=
  propLogic111 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (ZeroDimensionalSpace (sp8)) ↔ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne)))) fact165 fact169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (ExtremallyDisconnected (sp8)) ↔ (ExtremallyDisconnected (ℕ → Bool)) ∧ (ExtremallyDisconnected (OnePoint TopologyByExample.OmegaOne)))) fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.FSpace (sp8)) ↔ (TopologyByExample.FSpace (ℕ → Bool)) ∧ (TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne)))) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : ∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h739 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := OnePoint TopologyByExample.OmegaOne
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder)))
    have h738 : ∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder := propLogic114 (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) h739 fact189 fact103 fact350 fact130
    exact h738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.DyadicSpace (sp8)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)))) fact179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.EberleinCompactSpace (sp8)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.CorsonCompactSpace (sp8)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : ¬(PreconnectedSpace (sp8)) :=
  have _h747 : Nonempty (ℕ → Bool) := inferInstance
  have _h748 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic65 _ ((«conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((PreconnectedSpace (sp8)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : CompactSpace (sp8) :=
  propLogic111 _ _ _ ((«conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (CompactSpace (sp8)) ↔ (CompactSpace (ℕ → Bool)) ∧ (CompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact189 fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : T2Space (sp8) :=
  propLogic111 _ _ _ ((«conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (T2Space (sp8)) ↔ (T2Space (ℕ → Bool)) ∧ (T2Space (OnePoint TopologyByExample.OmegaOne)))) fact147 fact107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : ¬(Finite (sp9)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (Finite (sp9)) ↔ (Finite (ℕ → Bool)) ∧ (Finite (Ultrafilter ℕ)))) fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : CompactSpace (Ultrafilter ℕ) := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : CompactSpace (sp9) :=
  propLogic111 _ _ _ ((«conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (CompactSpace (sp9)) ↔ (CompactSpace (ℕ → Bool)) ∧ (CompactSpace (Ultrafilter ℕ)))) fact189 fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : ¬(SeqCompactSpace (sp9)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (SeqCompactSpace (sp9)) ↔ (SeqCompactSpace (ℕ → Bool)) ∧ (SeqCompactSpace (Ultrafilter ℕ)))) fact380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : ¬(Countable (sp9)) :=
  propLogic80 (CompactSpace (sp9)) (Countable (sp9)) (SeqCompactSpace (sp9)) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (sp9)) : SeqCompactSpace (sp9))) fact379 fact381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic49 (Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) (Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) (Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2) : Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum)) fact383 fact384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : ¬(Cardinal.mk (sp9) ≤ Cardinal.continuum) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (Cardinal.mk (sp9) ≤ Cardinal.continuum) ↔ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum))) fact385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : T2Space (Ultrafilter ℕ) := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic11 (CompactSpace (Ultrafilter ℕ)) (WeaklyLocallyCompactSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)) : WeaklyLocallyCompactSpace (Ultrafilter ℕ))) fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : RegularSpace (Ultrafilter ℕ) :=
  propLogic15 (RegularSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (WeaklyLocallyCompactSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)) : RegularSpace (Ultrafilter ℕ))) fact388 fact389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ) :=
  propLogic39 (RegularSpace (Ultrafilter ℕ)) (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) (TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (Ultrafilter ℕ)) : TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ))) fact387 fact390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : TopologyByExample.WeightAtMostContinuum (sp9) :=
  propLogic111 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.WeightAtMostContinuum (sp9)) ↔ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ)))) fact102 fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ¬(PerfectlyNormalSpace (Ultrafilter ℕ)) :=
  propLogic2 (CompletelyNormalSpace (Ultrafilter ℕ)) (PerfectlyNormalSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (Ultrafilter ℕ)) : CompletelyNormalSpace (Ultrafilter ℕ))) fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : ¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) :=
  propLogic0 (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) (PerfectlyNormalSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (Ultrafilter ℕ)) : PerfectlyNormalSpace (Ultrafilter ℕ))) fact394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologicalSpace.MetrizableSpace (sp9)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)))) fact395
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : TopologicalSpace.SeparableSpace Bool :=
  propLogic11 (SecondCountableTopology Bool) (TopologicalSpace.SeparableSpace Bool) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (Bool)) : TopologicalSpace.SeparableSpace Bool)) fact100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic86 _ _ ((«conditional_rule.countable-power-separable» (X := (Bool)) : (TopologicalSpace.SeparableSpace (ℕ → Bool)) ↔ (TopologicalSpace.SeparableSpace Bool))) fact397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic111 _ _ _ ((«conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologicalSpace.SeparableSpace (sp9)) ↔ (TopologicalSpace.SeparableSpace (ℕ → Bool)) ∧ (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)))) fact398 fact387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ → Bool)) : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : ∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (Ultrafilter ℕ)) : ∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : ∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic111 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact400 fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic6 (Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) (CompactSpace (Ultrafilter ℕ)) (FirstCountableTopology (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Ultrafilter ℕ)) : Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum)) fact378 fact388 fact385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : ¬(FirstCountableTopology (sp9)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (FirstCountableTopology (sp9)) ↔ (FirstCountableTopology (ℕ → Bool)) ∧ (FirstCountableTopology (Ultrafilter ℕ)))) fact403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : ¬(TopologyByExample.RadialSpace (Ultrafilter ℕ)) :=
  propLogic9 (CompactSpace (Ultrafilter ℕ)) (TopologyByExample.RadialSpace (Ultrafilter ℕ)) (SeqCompactSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (Ultrafilter ℕ)) : SeqCompactSpace (Ultrafilter ℕ))) fact378 fact388 fact380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : ¬(FrechetUrysohnSpace (Ultrafilter ℕ)) :=
  propLogic0 (FrechetUrysohnSpace (Ultrafilter ℕ)) (TopologyByExample.RadialSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (Ultrafilter ℕ)) : TopologyByExample.RadialSpace (Ultrafilter ℕ))) fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : ¬(FrechetUrysohnSpace (sp9)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (FrechetUrysohnSpace (sp9)) ↔ (FrechetUrysohnSpace (ℕ → Bool)) ∧ (FrechetUrysohnSpace (Ultrafilter ℕ)))) fact406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic11 (CompactSpace (Ultrafilter ℕ)) (CountablyCompactSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)) : CountablyCompactSpace (Ultrafilter ℕ))) fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : ¬(SequentialSpace (Ultrafilter ℕ)) :=
  propLogic12 (CountablyCompactSpace (Ultrafilter ℕ)) (SequentialSpace (Ultrafilter ℕ)) (SeqCompactSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Ultrafilter ℕ)) : SeqCompactSpace (Ultrafilter ℕ))) fact408 fact380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact410 : ¬(SequentialSpace (sp9)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (SequentialSpace (sp9)) ↔ (SequentialSpace (ℕ → Bool)) ∧ (SequentialSpace (Ultrafilter ℕ)))) fact409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : TopologyByExample.FSpace (Ultrafilter ℕ) :=
  propLogic11 (ExtremallyDisconnected (Ultrafilter ℕ)) (TopologyByExample.FSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (Ultrafilter ℕ)) : TopologyByExample.FSpace (Ultrafilter ℕ))) fact411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : ¬(Countable (Ultrafilter ℕ)) :=
  propLogic2 (Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) (Countable (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (Ultrafilter ℕ)) : Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum)) fact383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : ¬(Finite (Ultrafilter ℕ)) :=
  propLogic2 (Countable (Ultrafilter ℕ)) (Finite (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Ultrafilter ℕ)) : Countable (Ultrafilter ℕ))) fact413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ) :=
  propLogic7 (CompactSpace (Ultrafilter ℕ)) (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) (TopologyByExample.FSpace (Ultrafilter ℕ)) (Finite (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (Ultrafilter ℕ)) (h4 := h4) : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ))) fact412 fact378 fact388 fact414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) :=
  propLogic13 (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) (TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (Ultrafilter ℕ)) : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)))) fact415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : ¬(TopologyByExample.CountablyTightSpace (sp9)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.CountablyTightSpace (sp9)) ↔ (TopologyByExample.CountablyTightSpace (ℕ → Bool)) ∧ (TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)))) fact416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : ¬(TopologyByExample.RadialSpace (sp9)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.RadialSpace (sp9)) ↔ (TopologyByExample.RadialSpace (ℕ → Bool)) ∧ (TopologyByExample.RadialSpace (Ultrafilter ℕ)))) fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic96 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp9))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) → (TopologyByExample.HasNontrivialConvergentSequence (sp9))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp9)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ))))) fact137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : TopologyByExample.ContainsBetaNat (sp9) :=
  propLogic109 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : ((TopologyByExample.ContainsBetaNat (ℕ → Bool)) → (TopologyByExample.ContainsBetaNat (sp9))) ∧ ((TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) → (TopologyByExample.ContainsBetaNat (sp9))) ∧ ((TopologyByExample.ContainsBetaNat (sp9)) → (TopologyByExample.ContainsBetaNat (ℕ → Bool)) ∨ (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ))))) fact415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact421 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (PerfectlyNormalSpace (sp9)) ↔ (PerfectlyNormalSpace (ℕ → Bool)) ∧ (PerfectlyNormalSpace (Ultrafilter ℕ)))) fact394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : ¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)) :=
  propLogic21 (CompletelyNormalSpace (Ultrafilter ℕ)) (TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (Ultrafilter ℕ)) : CompletelyNormalSpace (Ultrafilter ℕ))) fact388 fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp9)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.HereditarilyParacompactSpace (sp9)) ↔ (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)))) fact422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : ¬(CompletelyNormalSpace (sp9)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (CompletelyNormalSpace (sp9)) ↔ (CompletelyNormalSpace (ℕ → Bool)) ∧ (CompletelyNormalSpace (Ultrafilter ℕ)))) fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact425 : ¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)) :=
  propLogic2 (TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) (TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Ultrafilter ℕ)) : TopologyByExample.CountablyTightSpace (Ultrafilter ℕ))) fact416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426 : ¬(TopologyByExample.HereditarilySeparableSpace (sp9)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.HereditarilySeparableSpace (sp9)) ↔ (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)))) fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.ScatteredSpace (sp9)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace (Ultrafilter ℕ)))) fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic50 (ExtremallyDisconnected (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (TotallySeparatedSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)) : TotallySeparatedSpace (Ultrafilter ℕ))) fact411 fact388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic17 (TotallyDisconnectedSpace (Ultrafilter ℕ)) (TotallySeparatedSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)) : TotallyDisconnectedSpace (Ultrafilter ℕ))) fact428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic51 (T2Space (Ultrafilter ℕ)) (TotallyDisconnectedSpace (Ultrafilter ℕ)) (WeaklyLocallyCompactSpace (Ultrafilter ℕ)) (ZeroDimensionalSpace (Ultrafilter ℕ)) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)) : ZeroDimensionalSpace (Ultrafilter ℕ))) fact388 fact429 fact389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : ZeroDimensionalSpace (sp9) :=
  propLogic111 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (ZeroDimensionalSpace (sp9)) ↔ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace (Ultrafilter ℕ)))) fact165 fact430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact432 : ¬(ExtremallyDisconnected (sp9)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (ExtremallyDisconnected (sp9)) ↔ (ExtremallyDisconnected (ℕ → Bool)) ∧ (ExtremallyDisconnected (Ultrafilter ℕ)))) fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : ¬(TopologyByExample.FSpace (sp9)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.FSpace (sp9)) ↔ (TopologyByExample.FSpace (ℕ → Bool)) ∧ (TopologyByExample.FSpace (Ultrafilter ℕ)))) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact434 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := by
  have h854 : (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) → (CompletelyNormalSpace (Ultrafilter ℕ)) := by
    clear * - 
    let X : Type _ := Ultrafilter ℕ
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Ultrafilter ℕ))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (Ultrafilter ℕ))
  have h853 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := propLogic2 (CompletelyNormalSpace (Ultrafilter ℕ)) (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) h854 fact393
  exact h853
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic115 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (Ultrafilter ℕ)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (Ultrafilter ℕ)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (Ultrafilter ℕ)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder)))) fact189 fact378 fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact436 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic16 (ExtremallyDisconnected (Ultrafilter ℕ)) (TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)) : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ))) fact411 fact388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact437 : ¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) :=
  propLogic20 (TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) (TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ)) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)))) fact436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact438 : ¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ)) :=
  propLogic52 (TopologyByExample.DyadicSpace (Ultrafilter ℕ)) (Finite (Ultrafilter ℕ)) (TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ))) fact414 fact437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact439 : ¬(TopologyByExample.DyadicSpace (sp9)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.DyadicSpace (sp9)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace (Ultrafilter ℕ)))) fact438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : ¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)) :=
  propLogic12 (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)) (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (Ultrafilter ℕ)) (h2 := h2) : TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) fact401 fact395
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact441 : ¬(TopologyByExample.EberleinCompactSpace (sp9)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.EberleinCompactSpace (sp9)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)))) fact440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442 : ¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)) :=
  propLogic46 (TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)) (TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (Ultrafilter ℕ)) : TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) fact387 fact395
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact443 : ¬(TopologyByExample.CorsonCompactSpace (sp9)) :=
  propLogic93 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TopologyByExample.CorsonCompactSpace (sp9)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)))) fact442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact444 : TopologyByExample.ScatteredSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (TopologyByExample.ScatteredSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (Bool)) : TopologyByExample.ScatteredSpace Bool)) fact125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact445 : T0Space Bool :=
  propLogic11 (TopologyByExample.ScatteredSpace Bool) (T0Space Bool) (fun _ ↦ («conditional_rule.scattered-implies-t0» (X := (Bool)) : T0Space Bool)) fact444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact446 : TotallySeparatedSpace Bool :=
  propLogic59 (T0Space Bool) (TotallySeparatedSpace Bool) (ZeroDimensionalSpace Bool) (fun _ _ ↦ («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Bool)) : TotallySeparatedSpace Bool)) fact164 fact445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : TotallyDisconnectedSpace Bool :=
  propLogic17 (TotallyDisconnectedSpace Bool) (TotallySeparatedSpace Bool) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (Bool)) : TotallyDisconnectedSpace Bool)) fact446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic86 _ _ ((«conditional_rule.countable-power-totally-disconnected» (X := (Bool)) : (TotallyDisconnectedSpace (ℕ → Bool)) ↔ (TotallyDisconnectedSpace Bool))) fact447
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : TotallyDisconnectedSpace (sp9) :=
  propLogic111 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (TotallyDisconnectedSpace (sp9)) ↔ (TotallyDisconnectedSpace (ℕ → Bool)) ∧ (TotallyDisconnectedSpace (Ultrafilter ℕ)))) fact448 fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact450 : ¬(DiscreteTopology (sp9)) :=
  propLogic91 _ _ _ ((«conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (DiscreteTopology (sp9)) ↔ (DiscreteTopology (ℕ → Bool)) ∧ (DiscreteTopology (Ultrafilter ℕ)))) fact157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact451 : ¬(PreconnectedSpace (sp9)) :=
  propLogic46 (PreconnectedSpace (sp9)) (DiscreteTopology (sp9)) (TotallyDisconnectedSpace (sp9)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp9)) : DiscreteTopology (sp9))) fact449 fact450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact452 : T2Space (sp9) :=
  propLogic111 _ _ _ ((«conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)) : (T2Space (sp9)) ↔ (T2Space (ℕ → Bool)) ∧ (T2Space (Ultrafilter ℕ)))) fact147 fact388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact453 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact454 : ¬(SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space)) fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : ¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) fact454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact456 : ¬(Finite (sp6)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (Finite (sp6)) ↔ (Finite TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (Finite unitInterval))) fact455
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact457 : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder := TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact458 : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact459 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact460 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h901 : (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    let : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h900 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic116 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h901 fact458 fact457 fact459
  exact h900
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact461 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h902 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h899 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic36 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h902 fact457 fact460
  exact h899
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact463 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologicalSpace.SeparableSpace (sp6)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologicalSpace.SeparableSpace unitInterval))) fact462
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact464 : ¬(Countable (sp6)) :=
  propLogic0 (Countable (sp6)) (TopologicalSpace.SeparableSpace (sp6)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp6)) : TopologicalSpace.SeparableSpace (sp6))) fact463
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact465 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h909 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
    have h908 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := propLogic11 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) h909 fact457
    exact h908
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466 : ¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space)) fact458 fact465 fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact467 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (Cardinal.mk (sp6) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk unitInterval ≤ Cardinal.continuum))) fact466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact468 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.WeightAtMostContinuum (sp6)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.WeightAtMostContinuum unitInterval))) fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact469 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact470 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologicalSpace.MetrizableSpace (sp6)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologicalSpace.MetrizableSpace unitInterval))) fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact471 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact472 : ¬(FirstCountableTopology (sp6)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (FirstCountableTopology (sp6)) ↔ (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (FirstCountableTopology unitInterval))) fact460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact473 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h926 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h925 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic36 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h926 fact457 fact460
  exact h925
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact474 : ¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact475 : ¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact476 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (FrechetUrysohnSpace (sp6)) ↔ (FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (FrechetUrysohnSpace unitInterval))) fact475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact477 : ¬(SequentialSpace (sp6)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (SequentialSpace (sp6)) ↔ (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (SequentialSpace unitInterval))) fact474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact478 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.CountablyTightSpace (sp6)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.CountablyTightSpace unitInterval))) fact473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact479 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h936 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h935 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic11 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) h936 fact457
    exact h935
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact480 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : TopologyByExample.RadialSpace unitInterval := by
  first
  | infer_instance
  |
    have h938 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (TopologyByExample.RadialSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace unitInterval)
    have h937 : TopologyByExample.RadialSpace unitInterval := propLogic11 (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (TopologyByExample.RadialSpace unitInterval) h938 fact480
    exact h937
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact482 : TopologyByExample.RadialSpace (sp6) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.RadialSpace (sp6)) ↔ (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.RadialSpace unitInterval))) fact479 fact481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact484 : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic56 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact458 fact465 fact483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact485 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact486 : CountablyCompactSpace unitInterval :=
  propLogic11 (CompactSpace unitInterval) (CountablyCompactSpace unitInterval) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (unitInterval)) : CountablyCompactSpace unitInterval)) fact485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact487 : SeqCompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h946 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CountablyCompactSpace unitInterval) → (SeqCompactSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1 h2
      let : CountablyCompactSpace unitInterval := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace unitInterval)
    have h943 : SeqCompactSpace unitInterval := propLogic39 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) h946 fact480 fact486
    exact h943
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact488 : SeqCompactSpace (sp6) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (SeqCompactSpace (sp6)) ↔ (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (SeqCompactSpace unitInterval))) fact484 fact487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact489 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic25 (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space)) fact484 fact455
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact490 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic41 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp6))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence unitInterval) → (TopologyByExample.HasNontrivialConvergentSequence (sp6))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp6)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence unitInterval)))) fact489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact491 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h955 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h954 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic17 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h955 fact457
    exact h954
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact492 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic55 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ¬(CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space))) fact491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact493 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h959 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h958 : CompletelyNormalSpace unitInterval := propLogic17 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) h959 fact480
    exact h958
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact494 : ¬(TopologyByExample.ContainsBetaNat unitInterval) :=
  propLogic55 (CompletelyNormalSpace unitInterval) (TopologyByExample.ContainsBetaNat unitInterval) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (unitInterval)) : ¬(CompletelyNormalSpace unitInterval))) fact493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact495 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.ContainsBetaNat (sp6))) ∧ ((TopologyByExample.ContainsBetaNat unitInterval) → (TopologyByExample.ContainsBetaNat (sp6))) ∧ ((TopologyByExample.ContainsBetaNat (sp6)) → (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) ∨ (TopologyByExample.ContainsBetaNat unitInterval)))) fact492 fact494
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact496 : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic11 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact497 : ¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) fact496 fact460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact498 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (PerfectlyNormalSpace (sp6)) ↔ (PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (PerfectlyNormalSpace unitInterval))) fact497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact499 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.HereditarilyParacompactSpace (sp6)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace unitInterval))) fact459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact500 : CompletelyNormalSpace (sp6) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (CompletelyNormalSpace (sp6)) ↔ (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (CompletelyNormalSpace unitInterval))) fact491 fact493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact501 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact502 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.HereditarilySeparableSpace (sp6)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.HereditarilySeparableSpace unitInterval))) fact501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact503 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact504 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact505 : ¬(DiscreteTopology unitInterval) :=
  propLogic12 (CompactSpace unitInterval) (DiscreteTopology unitInterval) (Finite unitInterval) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (unitInterval)) : Finite unitInterval)) fact485 fact504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact506 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic44 (DiscreteTopology unitInterval) (TopologyByExample.LocallyArcConnectedSpace unitInterval) (TopologyByExample.ScatteredSpace unitInterval) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)) : DiscreteTopology unitInterval)) fact503 fact505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact507 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.ScatteredSpace (sp6)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.ScatteredSpace unitInterval))) fact506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact508 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact509 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic11 (TopologyByExample.ArcConnectedSpace unitInterval) (TopologyByExample.PathPreconnectedSpace unitInterval) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)) : TopologyByExample.PathPreconnectedSpace unitInterval)) fact508
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact510 : PreconnectedSpace unitInterval :=
  propLogic17 (PreconnectedSpace unitInterval) (TopologyByExample.PathPreconnectedSpace unitInterval) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (unitInterval)) : PreconnectedSpace unitInterval)) fact509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact511 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact512 : T2Space unitInterval :=
  propLogic11 (TopologicalSpace.MetrizableSpace unitInterval) (T2Space unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (unitInterval)) : T2Space unitInterval)) fact511
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact513 : ¬(Subsingleton unitInterval) :=
  propLogic2 (Finite unitInterval) (Subsingleton unitInterval) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (unitInterval)) : Finite unitInterval)) fact504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact514 : ¬(PreirreducibleSpace unitInterval) :=
  propLogic46 (PreirreducibleSpace unitInterval) (Subsingleton unitInterval) (T2Space unitInterval) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (unitInterval)) : Subsingleton unitInterval)) fact512 fact513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact515 : ¬(IndiscreteTopology unitInterval) :=
  propLogic2 (PreirreducibleSpace unitInterval) (IndiscreteTopology unitInterval) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (unitInterval)) : PreirreducibleSpace unitInterval)) fact514
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact516 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic5 (PreconnectedSpace unitInterval) (IndiscreteTopology unitInterval) (ZeroDimensionalSpace unitInterval) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (unitInterval)) : IndiscreteTopology unitInterval)) fact510 fact515
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact517 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (ZeroDimensionalSpace (sp6)) ↔ (ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (ZeroDimensionalSpace unitInterval))) fact516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact518 : ¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic63 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space)) fact458 fact465 fact455 fact492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact519 : ¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic0 (ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact518
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact520 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (ExtremallyDisconnected (sp6)) ↔ (ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (ExtremallyDisconnected unitInterval))) fact519
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact521 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.FSpace (sp6)) ↔ (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.FSpace unitInterval))) fact518
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact522 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1007 : (((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h1006 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := propLogic117 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CompactSpace unitInterval) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) h1007 fact458 fact485 fact457 fact480
    exact h1006
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact523 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic12 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ ↦ («conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact491 fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact524 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.DyadicSpace (sp6)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.DyadicSpace unitInterval))) fact523
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact525 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h1015 : (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h1014 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic81 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) h1015 fact457 fact469
  exact h1014
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact526 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) fact525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact527 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.EberleinCompactSpace (sp6)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.EberleinCompactSpace unitInterval))) fact526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact528 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (TopologyByExample.CorsonCompactSpace (sp6)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.CorsonCompactSpace unitInterval))) fact525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact529 : ¬(PreconnectedSpace (sp6)) :=
  have _h1021 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  have _h1022 : Nonempty unitInterval := inferInstance
  propLogic65 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : ((PreconnectedSpace (sp6)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact530 : CompactSpace (sp6) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (CompactSpace (sp6)) ↔ (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (CompactSpace unitInterval))) fact458 fact485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact531 : T2Space (sp6) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)) : (T2Space (sp6)) ↔ (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (T2Space unitInterval))) fact465 fact512
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact532 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) := TopologyByExample.CompactSupercontinuumStar.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact533 : ¬(SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) fact532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact534 : ¬(Finite TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (Finite TopologyByExample.CompactSupercontinuumStar.Space) (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact535 : ¬(Finite (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (Finite (sp3)) ↔ (Finite TopologyByExample.CompactSupercontinuumStar.Space) ∧ (Finite TopologyByExample.FranklinCompact.Space))) fact534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact536 : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact537 : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact538 : T2Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : T2Space TopologyByExample.CompactSupercontinuumStar.Space)) fact537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact539 : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact540 : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact539
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact541 : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic17 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact542 : ¬(Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) fact541 fact538 fact532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact543 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic60 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact538 fact540 fact542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact544 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space))) fact543
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact545 : ¬(Countable (sp3)) :=
  propLogic0 (Countable (sp3)) (TopologicalSpace.SeparableSpace (sp3)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp3)) : TopologicalSpace.SeparableSpace (sp3))) fact544
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact546 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (Cardinal.mk (sp3) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum))) fact542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact547 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.WeightAtMostContinuum (sp3)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space))) fact532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact548 : ¬(FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact541 fact538 fact542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact549 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact550 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space))) fact549
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact551 : ¬(∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic61 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact541 fact538 fact539 fact542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact552 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact553 : ¬(FirstCountableTopology (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (FirstCountableTopology (sp3)) ↔ (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) ∧ (FirstCountableTopology TopologyByExample.FranklinCompact.Space))) fact548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact554 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact555 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (FrechetUrysohnSpace (sp3)) ↔ (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space))) fact554
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact556 : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact539
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact557 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact558 : SequentialSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (SequentialSpace (sp3)) ↔ (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (SequentialSpace TopologyByExample.FranklinCompact.Space))) fact556 fact557
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact559 : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact560 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) (SequentialSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space)) fact557
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact561 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.CountablyTightSpace (sp3)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space))) fact559 fact560
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact562 : ¬(TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic64 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) fact560 fact554
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact563 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.RadialSpace (sp3)) ↔ (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space))) fact562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact564 : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact541
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact565 : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic39 (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact556 fact564
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact566 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact567 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact568 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact569 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic56 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)) : SeqCompactSpace TopologyByExample.FranklinCompact.Space)) fact566 fact567 fact568
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact570 : SeqCompactSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (SeqCompactSpace (sp3)) ↔ (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (SeqCompactSpace TopologyByExample.FranklinCompact.Space))) fact565 fact569
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact571 : T1Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic17 (T1Space TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : T1Space TopologyByExample.CompactSupercontinuumStar.Space)) fact538
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact572 : ¬(DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic12 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (Finite TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Finite TopologyByExample.CompactSupercontinuumStar.Space)) fact541 fact534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact573 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic44 (DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact556 fact572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact574 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic62 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) (T1Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact571 fact573
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact575 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic41 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp3)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space)))) fact574
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact576 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact577 : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic15 (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact576 fact538
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact578 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic55 (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ¬(CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space))) fact577
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact579 : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact580 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) :=
  propLogic55 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) : ¬(Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum))) fact579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact581 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic19 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat (sp3)) → (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space)))) fact578 fact580
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact582 : ¬(PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact564 fact548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact583 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (PerfectlyNormalSpace (sp3)) ↔ (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space))) fact582
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact584 : ¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact585 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)) fact567 fact584
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact586 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.HereditarilyParacompactSpace (sp3)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space))) fact585
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact587 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (CompletelyNormalSpace (sp3)) ↔ (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space))) fact584
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact588 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact543
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact589 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp3)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space))) fact588
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact590 : ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact576
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact591 : PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact592 : ¬(IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact593 : ¬(ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic5 (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) (IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact591 fact592
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact594 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic22 (ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact590 fact538 fact593
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact595 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space))) fact594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact596 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (ZeroDimensionalSpace (sp3)) ↔ (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space))) fact593
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact597 : ¬(Subsingleton TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic2 (Finite TopologyByExample.CompactSupercontinuumStar.Space) (Subsingleton TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Finite TopologyByExample.CompactSupercontinuumStar.Space)) fact534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact598 : ¬(PreirreducibleSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic46 (PreirreducibleSpace TopologyByExample.CompactSupercontinuumStar.Space) (Subsingleton TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Subsingleton TopologyByExample.CompactSupercontinuumStar.Space)) fact538 fact597
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact599 : ¬(ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic12 (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) (ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space) (PreirreducibleSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : PreirreducibleSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact591 fact598
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact600 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (ExtremallyDisconnected (sp3)) ↔ (ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space) ∧ (ExtremallyDisconnected TopologyByExample.FranklinCompact.Space))) fact599
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact601 : ¬(TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic63 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) (Finite TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space)) fact541 fact538 fact534 fact578
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact602 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.FSpace (sp3)) ↔ (TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space))) fact601
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact603 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := by
  have h1150 : (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) → (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.CompactSupercontinuumStar.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)
  have h1149 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := propLogic64 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) h1150 fact559 fact548
  exact h1149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact604 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic58 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompactSpace TopologyByExample.FranklinCompact.Space) → (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompactSpace TopologyByExample.FranklinCompact.Space) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompactSpace TopologyByExample.FranklinCompact.Space) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder)))) fact541 fact566 fact603
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact605 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact606 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.DyadicSpace (sp3)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space))) fact605
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact607 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact608 : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)) : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact607
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact609 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact610 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic5 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space)) fact566 fact609
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact611 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space)) fact608 fact610
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact612 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.EberleinCompactSpace (sp3)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space))) fact611
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact613 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) fact554
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact614 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.CorsonCompactSpace (sp3)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space))) fact613
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact615 : ¬(PreconnectedSpace (sp3)) :=
  have _h1169 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h1170 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic65 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((PreconnectedSpace (sp3)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact616 : CompactSpace (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (CompactSpace (sp3)) ↔ (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (CompactSpace TopologyByExample.FranklinCompact.Space))) fact541 fact566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact617 : T2Space (sp3) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) : (T2Space (sp3)) ↔ (T2Space TopologyByExample.CompactSupercontinuumStar.Space) ∧ (T2Space TopologyByExample.FranklinCompact.Space))) fact538 fact567
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact618 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact619 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic17 (T1Space TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)) : T1Space TopologyByExample.SineInsertionConstruction.Space)) fact618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact620 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact621 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact622 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := by
  have h1181 : (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) → (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.SineInsertionConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
  have h1180 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) h1181 fact620 fact621
  exact h1180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact623 : ¬(Finite TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic46 (Finite TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (T1Space TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ («conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.SineInsertionConstruction.Space)) : ∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder)) fact619 fact622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact624 : ¬(Finite (sp2)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (Finite (sp2)) ↔ (Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (Finite TopologyByExample.SineInsertionConstruction.Space))) fact623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact625 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) := TopologyByExample.MeasureAlgebraStoneSpace.not_separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact626 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologicalSpace.SeparableSpace (sp2)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space))) fact625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact627 : ¬(Countable (sp2)) :=
  propLogic0 (Countable (sp2)) (TopologicalSpace.SeparableSpace (sp2)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp2)) : TopologicalSpace.SeparableSpace (sp2))) fact626
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact628 : ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact629 : TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic11 (ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact628
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact630 : CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact631 : T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact632 : ¬(Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) := TopologyByExample.MeasureAlgebraStoneSpace.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact633 : TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic7 (CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) (T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact629 fact630 fact631 fact632
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact634 : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum) :=
  propLogic20 (Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum))) fact633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact635 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (Cardinal.mk (sp2) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.SineInsertionConstruction.Space ≤ Cardinal.continuum))) fact634
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact636 : TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact637 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact638 : TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space :=
  propLogic11 (SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.SineInsertionConstruction.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space)) fact637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact639 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.WeightAtMostContinuum (sp2)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space))) fact636 fact638
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact640 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic46 (TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.dyadic-weight-at-most-c-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact636 fact625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact641 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic5 (CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact630 fact640
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact642 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologicalSpace.MetrizableSpace (sp2)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space))) fact641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact643 : ∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := TopologyByExample.MeasureAlgebraStoneSpace.countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact644 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic11 (SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space) (TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space)) fact637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact645 : ∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.SineInsertionConstruction.Space)) : ∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact644
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact646 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic53 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact643 fact645
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact647 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic16 (ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact628 fact631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact648 : ¬(DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic12 (CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) (Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : Finite TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact630 fact632
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact649 : ¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic26 (DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) (FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact647 fact648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact650 : ¬(FirstCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) (FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact651 : ¬(FirstCountableTopology (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (FirstCountableTopology (sp2)) ↔ (FirstCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space))) fact650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact652 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (FrechetUrysohnSpace (sp2)) ↔ (FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space))) fact649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact653 : ¬(SequentialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic21 (DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) (SequentialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact647 fact648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact654 : ¬(SequentialSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (SequentialSpace (sp2)) ↔ (SequentialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (SequentialSpace TopologyByExample.SineInsertionConstruction.Space))) fact653
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact655 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space))) fact633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact656 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.CountablyTightSpace (sp2)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.SineInsertionConstruction.Space))) fact655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact657 : ¬(SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic26 (Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) (SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : Finite TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact647 fact632
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact658 : ¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic9 (CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact630 fact631 fact657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact659 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.RadialSpace (sp2)) ↔ (TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.SineInsertionConstruction.Space))) fact658
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact660 : ¬(SeqCompactSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (SeqCompactSpace (sp2)) ↔ (SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (SeqCompactSpace TopologyByExample.SineInsertionConstruction.Space))) fact657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact661 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact662 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact663 : TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic16 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.SineInsertionConstruction.Space)) : TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space)) fact661 fact662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact664 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space :=
  propLogic37 (TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space) (Finite TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space)) fact663 fact623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact665 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic118 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraStoneSpace.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp2)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraStoneSpace.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space)))) fact664
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact666 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic41 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) → (TopologyByExample.ContainsBetaNat (sp2))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.SineInsertionConstruction.Space) → (TopologyByExample.ContainsBetaNat (sp2))) ∧ ((TopologyByExample.ContainsBetaNat (sp2)) → (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.SineInsertionConstruction.Space)))) fact633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact667 : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic20 (CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space))) fact633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact668 : ¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (PerfectlyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact667
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact669 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (PerfectlyNormalSpace (sp2)) ↔ (PerfectlyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space))) fact668
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact670 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic110 (CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact630 fact631 fact649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact671 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.HereditarilyParacompactSpace (sp2)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.SineInsertionConstruction.Space))) fact670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact672 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (CompletelyNormalSpace (sp2)) ↔ (CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space))) fact667
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact673 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact674 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp2)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.SineInsertionConstruction.Space))) fact673
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact675 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic0 (DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)) fact621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact676 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic5 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) (TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) : DiscreteTopology TopologyByExample.SineInsertionConstruction.Space)) fact620 fact675
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact677 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic81 (TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) (T1Space TopologyByExample.SineInsertionConstruction.Space) (TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) : TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space)) fact619 fact676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact678 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space))) fact677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact679 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic11 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (T2Space TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)) : T2Space TopologyByExample.SineInsertionConstruction.Space)) fact662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact680 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic45 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (T2Space TopologyByExample.SineInsertionConstruction.Space) (ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.SineInsertionConstruction.Space)) : ∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder)) fact661 fact679 fact662 fact622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact681 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (ZeroDimensionalSpace (sp2)) ↔ (ZeroDimensionalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space))) fact680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact682 : ¬(PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic0 (PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)) fact621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact683 : ¬(ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic12 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) (PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) : PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space)) fact620 fact682
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact684 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (ExtremallyDisconnected (sp2)) ↔ (ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space))) fact683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact685 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic11 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (RegularSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) : RegularSpace TopologyByExample.SineInsertionConstruction.Space)) fact662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact686 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic11 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space)) fact661
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact687 : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic15 (CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space) (RegularSpace TopologyByExample.SineInsertionConstruction.Space) (WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space)) fact685 fact686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact688 : ¬(TopologyByExample.FSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic119 (CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space) (∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.FSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ h3 ↦ («conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h3 := h3) : ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space)) fact687 fact645 fact683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact689 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic32 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.FSpace (sp2)) ↔ (TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.FSpace TopologyByExample.SineInsertionConstruction.Space))) fact688
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact690 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic120 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : ((CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) → (CompactSpace TopologyByExample.SineInsertionConstruction.Space) → (∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) → (CompactSpace TopologyByExample.SineInsertionConstruction.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) → (CompactSpace TopologyByExample.SineInsertionConstruction.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder)))) fact630 fact661 fact622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact691 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.DyadicSpace (sp2)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space))) fact640
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact692 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact643 fact641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact693 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.EberleinCompactSpace (sp2)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.SineInsertionConstruction.Space))) fact692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact694 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) : FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) fact649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact695 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic3 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (TopologyByExample.CorsonCompactSpace (sp2)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.SineInsertionConstruction.Space))) fact694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact696 : ¬(PreconnectedSpace (sp2)) :=
  have _h1307 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  have _h1308 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  propLogic65 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : ((PreconnectedSpace (sp2)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact697 : CompactSpace (sp2) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (CompactSpace (sp2)) ↔ (CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (CompactSpace TopologyByExample.SineInsertionConstruction.Space))) fact630 fact661
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact698 : T2Space (sp2) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)) : (T2Space (sp2)) ↔ (T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (T2Space TopologyByExample.SineInsertionConstruction.Space))) fact631 fact679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact699 : ¬(∀ S : Set (Set TopologyByExample.FirstCountableCorsonNonEberlein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FirstCountableCorsonNonEberlein.not_ccc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact700 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.FirstCountableCorsonNonEberlein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : ∀ S : Set (Set TopologyByExample.FirstCountableCorsonNonEberlein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact699
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact701 : ¬(SecondCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) fact700
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact702 : ¬(SecondCountableTopology (sp4)) :=
  propLogic84 _ _ ((«conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : ((SecondCountableTopology (sp4)) → (SecondCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) fact701
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact703 : ¬(Finite (sp4)) :=
  propLogic0 (Finite (sp4)) (SecondCountableTopology (sp4)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp4)) : SecondCountableTopology (sp4))) fact702
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact704 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic85 _ _ ((«conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : (TopologicalSpace.SeparableSpace (sp4)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space))) fact700
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact705 : ¬(Countable (sp4)) :=
  propLogic0 (Countable (sp4)) (TopologicalSpace.SeparableSpace (sp4)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp4)) : TopologicalSpace.SeparableSpace (sp4))) fact704
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact706 : CompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact707 : T2Space TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact708 : FirstCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact709 : Cardinal.mk TopologyByExample.FirstCountableCorsonNonEberlein.Space ≤ Cardinal.continuum :=
  propLogic27 (Cardinal.mk TopologyByExample.FirstCountableCorsonNonEberlein.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (FirstCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space) (T2Space TopologyByExample.FirstCountableCorsonNonEberlein.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : Cardinal.mk TopologyByExample.FirstCountableCorsonNonEberlein.Space ≤ Cardinal.continuum)) fact706 fact707 fact708
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact710 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic86 _ _ ((«conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : (Cardinal.mk (sp4) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FirstCountableCorsonNonEberlein.Space ≤ Cardinal.continuum))) fact709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact711 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic31 (Cardinal.mk TopologyByExample.FirstCountableCorsonNonEberlein.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (T2Space TopologyByExample.FirstCountableCorsonNonEberlein.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FirstCountableCorsonNonEberlein.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FirstCountableCorsonNonEberlein.Space)) fact706 fact707 fact709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact712 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic86 _ _ ((«conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : (TopologyByExample.WeightAtMostContinuum (sp4)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FirstCountableCorsonNonEberlein.Space))) fact711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact713 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) := TopologyByExample.FirstCountableCorsonNonEberlein.not_eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact714 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic5 (CompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : TopologyByExample.EberleinCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) fact706 fact713
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact715 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic84 _ _ ((«conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : ((TopologicalSpace.MetrizableSpace (sp4)) → (TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) fact714
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact716 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic85 _ _ ((«conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : (∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.FirstCountableCorsonNonEberlein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact699
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact717 : FirstCountableTopology (sp4) :=
  propLogic86 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : (FirstCountableTopology (sp4)) ↔ (FirstCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space))) fact708
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact718 : FrechetUrysohnSpace (sp4) :=
  propLogic11 (FirstCountableTopology (sp4)) (FrechetUrysohnSpace (sp4)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp4)) : FrechetUrysohnSpace (sp4))) fact717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact719 : FrechetUrysohnSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic11 (FirstCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space) (FrechetUrysohnSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : FrechetUrysohnSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) fact708
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact720 : SequentialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (SequentialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : SequentialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) fact719
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact721 : SequentialSpace (sp4) :=
  propLogic86 _ _ ((«conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : (SequentialSpace (sp4)) ↔ (SequentialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space))) fact720
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact722 : TopologyByExample.CountablyTightSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (SequentialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) fact720
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact723 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic121 _ _ _ _ ((«conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : ((CompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) → (T2Space TopologyByExample.FirstCountableCorsonNonEberlein.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) → (TopologyByExample.CountablyTightSpace (sp4))) ∧ ((CompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) → (T2Space TopologyByExample.FirstCountableCorsonNonEberlein.Space) → (TopologyByExample.CountablyTightSpace (sp4)) → (TopologyByExample.CountablyTightSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) fact706 fact707 fact722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact724 : TopologyByExample.RadialSpace (sp4) :=
  propLogic11 (FrechetUrysohnSpace (sp4)) (TopologyByExample.RadialSpace (sp4)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)) : TopologyByExample.RadialSpace (sp4))) fact718
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact725 : CountablyCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic11 (CompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (CountablyCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : CountablyCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) fact706
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact726 : SeqCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic39 (CountablyCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (SequentialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (SeqCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : SeqCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) fact720 fact725
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact727 : SeqCompactSpace (sp4) :=
  propLogic86 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : (SeqCompactSpace (sp4)) ↔ (SeqCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space))) fact726
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact728 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h1363 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic29 _ ((«conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence (sp4)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact729 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact730 : CompletelyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic15 (CompletelyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (T2Space TopologyByExample.FirstCountableCorsonNonEberlein.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : CompletelyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) fact729 fact707
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact731 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic55 (CompletelyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.FirstCountableCorsonNonEberlein.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : ¬(CompletelyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space))) fact730
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact732 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic85 _ _ ((«conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : (TopologyByExample.ContainsBetaNat (sp4)) ↔ (TopologyByExample.ContainsBetaNat TopologyByExample.FirstCountableCorsonNonEberlein.Space))) fact731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact733 : SigmaCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic11 (CompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (SigmaCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : SigmaCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) fact706
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact734 : LindelofSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic17 (LindelofSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (SigmaCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : LindelofSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) fact733
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact735 : ¬(HereditarilyLindelofSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.FirstCountableCorsonNonEberlein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : ∀ S : Set (Set TopologyByExample.FirstCountableCorsonNonEberlein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact699
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact736 : ¬(PerfectlyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic44 (HereditarilyLindelofSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (LindelofSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (PerfectlyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : HereditarilyLindelofSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) fact734 fact735
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact737 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic85 _ _ ((«conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : (PerfectlyNormalSpace (sp4)) ↔ (PerfectlyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space))) fact736
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact738 : T2Space (sp4) :=
  propLogic11 (T2Space TopologyByExample.FirstCountableCorsonNonEberlein.Space) (T2Space (sp4)) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : T2Space (sp4))) fact707
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact739 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic1 _ _ ((«conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : ((CompletelyNormalSpace (sp4)) → (PerfectlyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) fact736
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact740 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic21 (CompletelyNormalSpace (sp4)) (TopologyByExample.HereditarilyParacompactSpace (sp4)) (T2Space (sp4)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp4)) : CompletelyNormalSpace (sp4))) fact738 fact739
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact741 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) fact700
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact742 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic85 _ _ ((«conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp4)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space))) fact741
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact743 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h1392 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic65 _ ((«conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : ((TopologyByExample.ScatteredSpace (sp4)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact744 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1395 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic65 _ ((«conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : ((ZeroDimensionalSpace (sp4)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact745 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h1399 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic65 _ ((«conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : ((TopologyByExample.FSpace (sp4)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact746 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic0 (ExtremallyDisconnected (sp4)) (TopologyByExample.FSpace (sp4)) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (sp4)) : TopologyByExample.FSpace (sp4))) fact745
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact747 : ¬(Finite TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic21 (TopologyByExample.EberleinCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (Finite TopologyByExample.FirstCountableCorsonNonEberlein.Space) (T2Space TopologyByExample.FirstCountableCorsonNonEberlein.Space) (fun _ _ ↦ («conditional_rule.finite-t2-implies-eberlein-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : TopologyByExample.EberleinCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) fact707 fact713
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact748 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic84 _ _ ((«conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : ((∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (Finite TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) fact747
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact749 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.FirstCountableCorsonNonEberlein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : ∀ S : Set (Set TopologyByExample.FirstCountableCorsonNonEberlein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact699
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact750 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic84 _ _ ((«conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : ((TopologyByExample.DyadicSpace (sp4)) → (TopologyByExample.DyadicSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) fact749
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact751 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic85 _ _ ((«conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : (TopologyByExample.EberleinCompactSpace (sp4)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space))) fact713
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact752 : TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.corsonCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact753 : TopologyByExample.CorsonCompactSpace (sp4) :=
  propLogic86 _ _ ((«conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : (TopologyByExample.CorsonCompactSpace (sp4)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space))) fact752
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact754 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic29 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : ((TopologyByExample.PathPreconnectedSpace (sp4)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact755 : PreconnectedSpace (sp4) :=
  propLogic17 (PreconnectedSpace (sp4)) (TopologyByExample.PathPreconnectedSpace (sp4)) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (sp4)) : PreconnectedSpace (sp4))) fact754
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact756 : CompactSpace (sp4) :=
  have _h1419 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic11 (CompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (CompactSpace (sp4)) (fun _ ↦ («conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) : CompactSpace (sp4))) fact706
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact757 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact758 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1427 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h1426 : T2Space TopologyByExample.OpenLongRay := propLogic11 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) h1427 fact757
    exact h1426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact759 : T1Space TopologyByExample.OpenLongRay :=
  propLogic17 (T1Space TopologyByExample.OpenLongRay) (T2Space TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)) : T1Space TopologyByExample.OpenLongRay)) fact758
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact760 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic28 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)) : (T1Space (OnePoint TopologyByExample.OpenLongRay)) ↔ (T1Space TopologyByExample.OpenLongRay))) fact759
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact761 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  have _h1430 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic17 (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) (T1Space (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay))) fact760
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact762 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic29 _ ((«conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact763 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact764 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)) : ∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact763
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact765 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic0 (SecondCountableTopology TopologyByExample.OpenLongRay) (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)) : TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay)) fact764
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact766 : ¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)) : ((SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (SecondCountableTopology TopologyByExample.OpenLongRay)))) fact765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact767 : ¬(SecondCountableTopology (sp0)) :=
  propLogic122 _ _ _ _ _ ((«conditional_rule.wedge-second-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SecondCountableTopology (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SecondCountableTopology (sp0)) → (SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SecondCountableTopology (sp0)) → (SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact766
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact768 : ¬(Finite (sp0)) :=
  propLogic0 (Finite (sp0)) (SecondCountableTopology (sp0)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp0)) : SecondCountableTopology (sp0))) fact767
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact769 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic33 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OpenLongRay)) : (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay))) fact764
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact770 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic122 _ _ _ _ _ ((«conditional_rule.wedge-separable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.SeparableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.SeparableSpace (sp0)) → (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.SeparableSpace (sp0)) → (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact769
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact771 : ¬(Countable (sp0)) :=
  propLogic0 (Countable (sp0)) (TopologicalSpace.SeparableSpace (sp0)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp0)) : TopologicalSpace.SeparableSpace (sp0))) fact770
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact772 : ¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  propLogic85 _ _ ((«conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum))) fact201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact773 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic123 _ _ _ _ _ ((«conditional_rule.wedge-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum) → (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) → (Cardinal.mk (sp0) ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (Cardinal.mk (sp0) ≤ Cardinal.continuum) → (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (Cardinal.mk (sp0) ≤ Cardinal.continuum) → (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)))) fact761 fact762 fact772
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact774 : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic85 _ _ ((«conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space))) fact191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact775 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic124 _ _ _ _ _ ((«conditional_rule.wedge-weight-at-most-c» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.WeightAtMostContinuum (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.WeightAtMostContinuum (sp0)) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.WeightAtMostContinuum (sp0)) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact774
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact776 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact777 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)) : ((PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) → (PerfectlyNormalSpace TopologyByExample.OpenLongRay)))) fact776
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact778 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) : PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay))) fact777
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact779 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic122 _ _ _ _ _ ((«conditional_rule.wedge-metrizable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.MetrizableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.MetrizableSpace (sp0)) → (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologicalSpace.MetrizableSpace (sp0)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact778
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact780 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic33 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)) : (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact763
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact781 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic125 _ _ _ _ _ ((«conditional_rule.wedge-countable-chain-condition» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact761 fact762 fact780
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact782 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact783 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact784 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic12 (TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay) (LindelofSpace TopologyByExample.OpenLongRay) (ParacompactSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)) : ParacompactSpace TopologyByExample.OpenLongRay)) fact782 fact783
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact785 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic35 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)) : ((T1Space TopologyByExample.OpenLongRay) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (LindelofSpace TopologyByExample.OpenLongRay)))) fact759 fact784
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact786 : ¬(FirstCountableTopology (sp0)) :=
  propLogic125 _ _ _ _ _ ((«conditional_rule.wedge-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FirstCountableTopology (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FirstCountableTopology (sp0)) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FirstCountableTopology (sp0)) → (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact785
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact787 : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact788 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) : SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) fact787
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact789 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic125 _ _ _ _ _ ((«conditional_rule.wedge-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) → (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FrechetUrysohnSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FrechetUrysohnSpace (sp0)) → (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (FrechetUrysohnSpace (sp0)) → (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact788
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact790 : ¬(SequentialSpace (sp0)) :=
  propLogic122 _ _ _ _ _ ((«conditional_rule.wedge-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) → (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SequentialSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SequentialSpace (sp0)) → (SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SequentialSpace (sp0)) → (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact787
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact791 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact792 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic125 _ _ _ _ _ ((«conditional_rule.wedge-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CountablyTightSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact791
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact793 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.CompactHausdorff.longCircle_radial
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact794 : TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic86 _ _ ((«conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space))) fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact795 : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic11 (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) fact794
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact796 : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic11 (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) fact795
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact797 : TopologyByExample.RadialSpace (sp0) :=
  propLogic126 _ _ _ _ _ ((«conditional_rule.wedge-radial» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.RadialSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact793 fact796
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact798 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact799 : SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic40 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OpenLongRay)) : ((FirstCountableTopology TopologyByExample.OpenLongRay) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay))))) fact798
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact800 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic86 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) : (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ↔ (SeqCompactSpace TopologyByExample.FortTwoToC.Space))) fact212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact801 : SeqCompactSpace (sp0) :=
  propLogic126 _ _ _ _ _ ((«conditional_rule.wedge-sequentially-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SeqCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SeqCompactSpace (sp0)) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (SeqCompactSpace (sp0)) → (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact799 fact800
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact802 : FrechetUrysohnSpace TopologyByExample.OpenLongRay :=
  propLogic11 (FirstCountableTopology TopologyByExample.OpenLongRay) (FrechetUrysohnSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenLongRay)) : FrechetUrysohnSpace TopologyByExample.OpenLongRay)) fact798
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact803 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact804 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic0 (DiscreteTopology TopologyByExample.OpenLongRay) (TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)) : TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay)) fact803
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact805 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) :=
  propLogic34 (DiscreteTopology TopologyByExample.OpenLongRay) (FrechetUrysohnSpace TopologyByExample.OpenLongRay) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OpenLongRay)) : DiscreteTopology TopologyByExample.OpenLongRay)) fact802 fact804
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact806 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay :=
  propLogic62 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) (T1Space TopologyByExample.OpenLongRay) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OpenLongRay)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay)) fact759 fact805
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact807 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic17 (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OpenLongRay)) : TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay))) fact806
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact808 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic127 _ _ _ _ _ ((«conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HasNontrivialConvergentSequence (sp0)) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact807
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact809 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1510 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h1509 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic17 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) h1510 fact757
    exact h1509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact810 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact811 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic113 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)) : ((CompletelyNormalSpace TopologyByExample.OpenLongRay) → (T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay))))) fact809 fact758 fact810
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact812 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic55 (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) fact811
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact813 : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic15 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space)) fact238 fact197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact814 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic55 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(CompletelyNormalSpace TopologyByExample.FortTwoToC.Space))) fact813
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact815 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic85 _ _ ((«conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ↔ (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space))) fact814
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact816 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic128 _ _ _ _ _ ((«conditional_rule.wedge-contains-beta-nat» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ContainsBetaNat (sp0)) → (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) ∨ (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact812 fact815
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact817 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic122 _ _ _ _ _ ((«conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) → (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PerfectlyNormalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PerfectlyNormalSpace (sp0)) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PerfectlyNormalSpace (sp0)) → (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact777
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact818 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OpenLongRay)) : ((TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (ParacompactSpace TopologyByExample.OpenLongRay)))) fact783
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact819 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic122 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilyParacompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact818
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact820 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic1 _ _ ((«conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : ((CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)))) fact230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact821 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic123 _ _ _ _ _ ((«conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) → (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompletelyNormalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompletelyNormalSpace (sp0)) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompletelyNormalSpace (sp0)) → (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact820
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact822 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))) fact791
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact823 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic122 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-separable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilySeparableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact822
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact824 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact825 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic44 (DiscreteTopology TopologyByExample.OpenLongRay) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)) : DiscreteTopology TopologyByExample.OpenLongRay)) fact824 fact804
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact826 : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic33 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)) : (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay))) fact825
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact827 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic122 _ _ _ _ _ ((«conditional_rule.wedge-scattered» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ScatteredSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ScatteredSpace (sp0)) → (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.ScatteredSpace (sp0)) → (TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact826
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact828 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact829 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic17 (PreconnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)) : PreconnectedSpace TopologyByExample.OpenLongRay)) fact828
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact830 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic0 (IndiscreteTopology TopologyByExample.OpenLongRay) (PerfectlyNormalSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)) : PerfectlyNormalSpace TopologyByExample.OpenLongRay)) fact776
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact831 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic5 (PreconnectedSpace TopologyByExample.OpenLongRay) (IndiscreteTopology TopologyByExample.OpenLongRay) (ZeroDimensionalSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)) : IndiscreteTopology TopologyByExample.OpenLongRay)) fact829 fact830
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact832 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)) : ((ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) → (ZeroDimensionalSpace TopologyByExample.OpenLongRay)))) fact831
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact833 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic122 _ _ _ _ _ ((«conditional_rule.wedge-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) → (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (ZeroDimensionalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (ZeroDimensionalSpace (sp0)) → (ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (ZeroDimensionalSpace (sp0)) → (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact832
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact834 : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic30 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)) : ((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (T2Space TopologyByExample.OpenLongRay)) ∧ ((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay)) ∧ ((T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (T2Space (OnePoint TopologyByExample.OpenLongRay))))) fact758 fact810
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact835 : T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic11 (T2Space TopologyByExample.FortTwoToC.Space) (T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FortTwoToC.Space)) : T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) fact197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact836 : T2Space (sp0) :=
  propLogic126 _ _ _ _ _ ((«conditional_rule.wedge-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (T2Space (OnePoint TopologyByExample.OpenLongRay)) → (T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (T2Space (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (T2Space (sp0)) → (T2Space (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (T2Space (sp0)) → (T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact834 fact835
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact837 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic5 (PreconnectedSpace TopologyByExample.OpenLongRay) (DiscreteTopology TopologyByExample.OpenLongRay) (TotallyDisconnectedSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)) : DiscreteTopology TopologyByExample.OpenLongRay)) fact829 fact804
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact838 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic2 (TotallyDisconnectedSpace TopologyByExample.OpenLongRay) (TotallySeparatedSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)) : TotallyDisconnectedSpace TopologyByExample.OpenLongRay)) fact837
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact839 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.OpenLongRay)) : ((TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay)) → (TotallySeparatedSpace TopologyByExample.OpenLongRay)))) fact838
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact840 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic122 _ _ _ _ _ ((«conditional_rule.wedge-totally-separated» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay)) → (TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TotallySeparatedSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TotallySeparatedSpace (sp0)) → (TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TotallySeparatedSpace (sp0)) → (TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact839
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact841 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic81 (ExtremallyDisconnected (sp0)) (T2Space (sp0)) (TotallySeparatedSpace (sp0)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp0)) : TotallySeparatedSpace (sp0))) fact836 fact840
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact842 : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic129 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)) : ((T1Space TopologyByExample.OpenLongRay) → (CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay)) → (T2Space TopologyByExample.OpenLongRay)) ∧ ((T1Space TopologyByExample.OpenLongRay) → (CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay)) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay)) ∧ ((T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay))))) fact758 fact810
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact843 : ¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic47 (CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) (T2Space (OnePoint TopologyByExample.OpenLongRay)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OpenLongRay)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)))) fact842 fact834 fact807
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact844 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic130 _ _ _ _ _ ((«conditional_rule.wedge-f-space-reflection» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact843
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact845 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h1573 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (CompletelyNormalSpace (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp0))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp0))
  have h1572 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic2 (CompletelyNormalSpace (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) h1573 fact821
  exact h1572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact846 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic2 (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp0)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (sp0)) : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact781
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact847 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) : FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) fact788
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact848 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) : TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay))) fact847
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact849 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic125 _ _ _ _ _ ((«conditional_rule.wedge-eberlein-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.EberleinCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.EberleinCompactSpace (sp0)) → (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.EberleinCompactSpace (sp0)) → (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact848
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact850 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic125 _ _ _ _ _ ((«conditional_rule.wedge-corson-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CorsonCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CorsonCompactSpace (sp0)) → (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (TopologyByExample.CorsonCompactSpace (sp0)) → (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact847
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact851 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact852 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 (CompactSpace TopologyByExample.OpenLongRay) (CountablyCompactSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)) : CountablyCompactSpace TopologyByExample.OpenLongRay)) fact851
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact853 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)) : ((PreconnectedSpace TopologyByExample.OpenLongRay) → (CompactSpace TopologyByExample.OpenLongRay) ∨ (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay))))) fact852 fact829
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact854 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic29 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact855 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic17 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) fact854
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact856 : PreconnectedSpace (sp0) :=
  propLogic131 _ _ _ _ _ ((«conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) → (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PreconnectedSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PreconnectedSpace (sp0)) → (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (PreconnectedSpace (sp0)) → (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact853 fact855
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact857 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic29 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)) : ((CompactSpace (OnePoint TopologyByExample.OpenLongRay)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact858 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  have _h1598 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic11 (CompactSpace TopologyByExample.FortTwoToC.Space) (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ («conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact859 : CompactSpace (sp0) :=
  propLogic131 _ _ _ _ _ ((«conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) : ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompactSpace (sp0)) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ ((TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) → (CompactSpace (sp0)) → (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))))) fact761 fact762 fact857 fact858
-- 0011111111111101111000001111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(Finite Circle)) ∧ (¬(Countable Circle)) ∧ (Cardinal.mk Circle ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (TopologicalSpace.SeparableSpace Circle) ∧ (∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Circle) ∧ (FrechetUrysohnSpace Circle) ∧ (SequentialSpace Circle) ∧ (TopologyByExample.CountablyTightSpace Circle) ∧ (TopologyByExample.RadialSpace Circle) ∧ (SeqCompactSpace Circle) ∧ (TopologyByExample.HasNontrivialConvergentSequence Circle) ∧ (¬(TopologyByExample.ContainsBetaNat Circle)) ∧ (PerfectlyNormalSpace Circle) ∧ (TopologyByExample.HereditarilyParacompactSpace Circle) ∧ (CompletelyNormalSpace Circle) ∧ (TopologyByExample.HereditarilySeparableSpace Circle) ∧ (¬(TopologyByExample.ScatteredSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(ExtremallyDisconnected Circle)) ∧ (¬(TopologyByExample.FSpace Circle)) ∧ (¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace Circle) ∧ (TopologyByExample.EberleinCompactSpace Circle) ∧ (TopologyByExample.CorsonCompactSpace Circle) ∧ (PreconnectedSpace Circle) := ⟨fact0, fact3, fact8, fact12, fact5, fact13, fact15, fact7, fact16, fact17, fact19, fact20, fact21, fact22, fact25, fact23, fact26, fact24, fact18, fact29, fact31, fact35, fact39, fact30, fact14, fact40, fact41, fact33⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow (Circle) = (fun i ↦ (252166140 : Nat).testBit i.val) :=
  Core.mk_realises 252166140 (dec_false fact0) (dec_false fact3) (dec_true fact8) (dec_true fact12) (dec_true fact5) (dec_true fact13) (dec_true fact15) (dec_true fact7) (dec_true fact16) (dec_true fact17) (dec_true fact19) (dec_true fact20) (dec_true fact21) (dec_true fact22) (dec_false fact25) (dec_true fact23) (dec_true fact26) (dec_true fact24) (dec_true fact18) (dec_false fact29) (dec_false fact31) (dec_false fact35) (dec_false fact39) (dec_false fact30) (dec_true fact14) (dec_true fact40) (dec_true fact41) (dec_true fact33)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (252166140 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, ⟨fact4, fact6⟩, realises9⟩
-- 0011000111111100110000010001: lexicographic-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(Finite TopologyByExample.LexicographicSquare)) ∧ (¬(Countable TopologyByExample.LexicographicSquare)) ∧ (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.LexicographicSquare) ∧ (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) ∧ (SequentialSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare) ∧ (SeqCompactSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicSquare)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicSquare) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LexicographicSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicSquare)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare)) ∧ (PreconnectedSpace TopologyByExample.LexicographicSquare) := ⟨fact45, fact46, fact48, fact53, fact55, fact43, fact42, fact56, fact57, fact58, fact59, fact60, fact62, fact66, fact67, fact71, fact72, fact73, fact74, fact81, fact80, fact83, fact84, fact51, fact54, fact86, fact85, fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (TopologyByExample.LexicographicSquare) = (fun i ↦ (142819212 : Nat).testBit i.val) :=
  Core.mk_realises 142819212 (dec_false fact45) (dec_false fact46) (dec_true fact48) (dec_true fact53) (dec_false fact55) (dec_false fact43) (dec_false fact42) (dec_true fact56) (dec_true fact57) (dec_true fact58) (dec_true fact59) (dec_true fact60) (dec_true fact62) (dec_true fact66) (dec_false fact67) (dec_false fact71) (dec_true fact72) (dec_true fact73) (dec_false fact74) (dec_false fact81) (dec_false fact80) (dec_false fact83) (dec_false fact84) (dec_true fact51) (dec_false fact54) (dec_false fact86) (dec_false fact85) (dec_true fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142819212 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicSquare), inferInstance, ⟨fact50, fact52⟩, realises30⟩
-- 0011000000001100000010000000: product(cantor-set, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(Finite ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact92, fact94, fact98, fact109, fact113, fact115, fact117, fact124, fact139, fact141, fact142, fact138, fact145, fact146, fact149, fact150, fact153, fact158, fact161, fact163, fact170, fact173, fact177, fact178, fact180, fact184, fact185, fact188⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1060876 : Nat).testBit i.val) :=
  Core.mk_realises 1060876 (dec_false fact92) (dec_false fact94) (dec_true fact98) (dec_true fact109) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_false fact124) (dec_false fact139) (dec_false fact141) (dec_false fact142) (dec_false fact138) (dec_true fact145) (dec_true fact146) (dec_false fact149) (dec_false fact150) (dec_false fact153) (dec_false fact158) (dec_false fact161) (dec_false fact163) (dec_true fact170) (dec_false fact173) (dec_false fact177) (dec_false fact178) (dec_false fact180) (dec_false fact184) (dec_false fact185) (dec_false fact188)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060876 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact190, fact148⟩, realises53⟩
-- 0000000011111100000110000110: product(fort-two-to-c, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) := ⟨fact194, fact204, fact205, fact206, fact209, fact210, fact214, fact215, fact217, fact218, fact221, fact222, fact223, fact226, fact228, fact231, fact234, fact233, fact236, fact237, fact241, fact244, fact247, fact249, fact251, fact252, fact216, fact255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (102252288 : Nat).testBit i.val) :=
  Core.mk_realises 102252288 (dec_false fact194) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact209) (dec_false fact210) (dec_false fact214) (dec_false fact215) (dec_true fact217) (dec_true fact218) (dec_true fact221) (dec_true fact222) (dec_true fact223) (dec_true fact226) (dec_false fact228) (dec_false fact231) (dec_false fact234) (dec_false fact233) (dec_false fact236) (dec_true fact237) (dec_true fact241) (dec_false fact244) (dec_false fact247) (dec_false fact249) (dec_false fact251) (dec_true fact252) (dec_true fact216) (dec_false fact255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102252288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact256, fact227⟩, realises63⟩
-- 0001000000001100000000000000: product(lexicographic-interval-cantor, connected-lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(Finite ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), @OrderTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) := ⟨fact261, fact265, fact266, fact269, fact274, fact275, fact276, fact277, fact284, fact286, fact287, fact283, fact294, fact296, fact298, fact303, fact305, fact310, fact314, fact316, fact320, fact323, fact327, fact328, fact331, fact334, fact335, fact337⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) = (fun i ↦ (12296 : Nat).testBit i.val) :=
  Core.mk_realises 12296 (dec_false fact261) (dec_false fact265) (dec_false fact266) (dec_true fact269) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact284) (dec_false fact286) (dec_false fact287) (dec_false fact283) (dec_true fact294) (dec_true fact296) (dec_false fact298) (dec_false fact303) (dec_false fact305) (dec_false fact310) (dec_false fact314) (dec_false fact316) (dec_false fact320) (dec_false fact323) (dec_false fact327) (dec_false fact328) (dec_false fact331) (dec_false fact334) (dec_false fact335) (dec_false fact337)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), inferInstance, ⟨fact338, fact297⟩, realises70⟩
-- 0011000000011100010010010000: sum(cantor-set, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact339, fact341, fact342, fact343, fact344, fact340, fact345, fact346, fact347, fact348, fact349, fact353, fact354, fact355, fact359, fact360, fact361, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (9582604 : Nat).testBit i.val) :=
  Core.mk_realises 9582604 (dec_false fact339) (dec_false fact341) (dec_true fact342) (dec_true fact343) (dec_false fact344) (dec_false fact340) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_true fact353) (dec_true fact354) (dec_true fact355) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_true fact364) (dec_false fact365) (dec_false fact366) (dec_true fact367) (dec_false fact368) (dec_false fact369) (dec_true fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9582604 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact375, fact376⟩, realises96⟩
-- 0001011000000110000010000000: sum(cantor-set, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(Finite ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (∀ S : Set (Set ((ℕ → Bool) ⊕ (Ultrafilter ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (Ultrafilter ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) := ⟨fact377, fact382, fact386, fact392, fact396, fact399, fact402, fact404, fact407, fact410, fact417, fact418, fact381, fact419, fact420, fact421, fact423, fact424, fact426, fact427, fact431, fact432, fact433, fact435, fact439, fact441, fact443, fact451⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  Core.mk_realises 1073256 (dec_false fact377) (dec_false fact382) (dec_false fact386) (dec_true fact392) (dec_false fact396) (dec_true fact399) (dec_true fact402) (dec_false fact404) (dec_false fact407) (dec_false fact410) (dec_false fact417) (dec_false fact418) (dec_false fact381) (dec_true fact419) (dec_true fact420) (dec_false fact421) (dec_false fact423) (dec_false fact424) (dec_false fact426) (dec_false fact427) (dec_true fact431) (dec_false fact432) (dec_false fact433) (dec_false fact435) (dec_false fact439) (dec_false fact441) (dec_false fact443) (dec_false fact451)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Ultrafilter ℕ)), inferInstance, ⟨fact379, fact452⟩, realises98⟩
-- 0000000000011100010000010000: sum(closed-ordinal-c-plus, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(SequentialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (SeqCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (CompletelyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (∃ o : LinearOrder ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)), @OrderTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) := ⟨fact456, fact464, fact467, fact468, fact470, fact463, fact471, fact472, fact476, fact477, fact478, fact482, fact488, fact490, fact495, fact498, fact499, fact500, fact502, fact507, fact517, fact520, fact521, fact522, fact524, fact527, fact528, fact529⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) = (fun i ↦ (8534016 : Nat).testBit i.val) :=
  Core.mk_realises 8534016 (dec_false fact456) (dec_false fact464) (dec_false fact467) (dec_false fact468) (dec_false fact470) (dec_false fact463) (dec_false fact471) (dec_false fact472) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_true fact482) (dec_true fact488) (dec_true fact490) (dec_false fact495) (dec_false fact498) (dec_false fact499) (dec_true fact500) (dec_false fact502) (dec_false fact507) (dec_false fact517) (dec_false fact520) (dec_false fact521) (dec_true fact522) (dec_false fact524) (dec_false fact527) (dec_false fact528) (dec_false fact529)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)), inferInstance, ⟨fact530, fact531⟩, realises108⟩
-- 0000000001101100000000000000: sum(compact-supercontinuum-star, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (¬(Finite ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact535, fact545, fact546, fact547, fact550, fact544, fact552, fact553, fact555, fact558, fact561, fact563, fact570, fact575, fact581, fact583, fact586, fact587, fact589, fact595, fact596, fact600, fact602, fact604, fact606, fact612, fact614, fact615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (13824 : Nat).testBit i.val) :=
  Core.mk_realises 13824 (dec_false fact535) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact550) (dec_false fact544) (dec_false fact552) (dec_false fact553) (dec_false fact555) (dec_true fact558) (dec_true fact561) (dec_false fact563) (dec_true fact570) (dec_true fact575) (dec_false fact581) (dec_false fact583) (dec_false fact586) (dec_false fact587) (dec_false fact589) (dec_false fact595) (dec_false fact596) (dec_false fact600) (dec_false fact602) (dec_false fact604) (dec_false fact606) (dec_false fact612) (dec_false fact614) (dec_false fact615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (13824 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact616, fact617⟩, realises110⟩
-- 0001001000000110000000000000: sum(measure-algebra-stone-space, arcless-hereditarily-decomposable-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (¬(Finite ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Countable ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), @OrderTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) := ⟨fact624, fact627, fact635, fact639, fact642, fact626, fact646, fact651, fact652, fact654, fact656, fact659, fact660, fact665, fact666, fact669, fact671, fact672, fact674, fact678, fact681, fact684, fact689, fact690, fact691, fact693, fact695, fact696⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) = (fun i ↦ (24648 : Nat).testBit i.val) :=
  Core.mk_realises 24648 (dec_false fact624) (dec_false fact627) (dec_false fact635) (dec_true fact639) (dec_false fact642) (dec_false fact626) (dec_true fact646) (dec_false fact651) (dec_false fact652) (dec_false fact654) (dec_false fact656) (dec_false fact659) (dec_false fact660) (dec_true fact665) (dec_true fact666) (dec_false fact669) (dec_false fact671) (dec_false fact672) (dec_false fact674) (dec_false fact678) (dec_false fact681) (dec_false fact684) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact693) (dec_false fact695) (dec_false fact696)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24648 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), inferInstance, ⟨fact697, fact698⟩, realises138⟩
-- 0011000111111100000000000011: uniform-cone(first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) := ⟨fact703, fact705, fact710, fact712, fact715, fact704, fact716, fact717, fact718, fact721, fact723, fact724, fact727, fact728, fact732, fact737, fact740, fact739, fact742, fact743, fact744, fact746, fact745, fact748, fact750, fact751, fact753, fact755⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (201342860 : Nat).testBit i.val) :=
  Core.mk_realises 201342860 (dec_false fact703) (dec_false fact705) (dec_true fact710) (dec_true fact712) (dec_false fact715) (dec_false fact704) (dec_false fact716) (dec_true fact717) (dec_true fact718) (dec_true fact721) (dec_true fact723) (dec_true fact724) (dec_true fact727) (dec_true fact728) (dec_false fact732) (dec_false fact737) (dec_false fact740) (dec_false fact739) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact746) (dec_false fact745) (dec_false fact748) (dec_false fact750) (dec_false fact751) (dec_true fact753) (dec_true fact755)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201342860 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨fact756, fact738⟩, realises156⟩
-- 0000000000011100000000000001: wedge(long-circle, uniform-cone(fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (¬(Finite (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), @OrderTopology (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) := ⟨fact768, fact771, fact773, fact775, fact779, fact770, fact781, fact786, fact789, fact790, fact792, fact797, fact801, fact808, fact816, fact817, fact819, fact821, fact823, fact827, fact833, fact841, fact844, fact845, fact846, fact849, fact850, fact856⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (134232064 : Nat).testBit i.val) :=
  Core.mk_realises 134232064 (dec_false fact768) (dec_false fact771) (dec_false fact773) (dec_false fact775) (dec_false fact779) (dec_false fact770) (dec_false fact781) (dec_false fact786) (dec_false fact789) (dec_false fact790) (dec_false fact792) (dec_true fact797) (dec_true fact801) (dec_true fact808) (dec_false fact816) (dec_false fact817) (dec_false fact819) (dec_false fact821) (dec_false fact823) (dec_false fact827) (dec_false fact833) (dec_false fact841) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact849) (dec_false fact850) (dec_true fact856)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134232064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨fact859, fact836⟩, realises174⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
