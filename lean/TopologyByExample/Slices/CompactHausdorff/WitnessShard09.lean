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
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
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
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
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
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 09 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp1 := (TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact0 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic2 (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic2 (Finite TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic14 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space)) fact3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic14 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CompactSpace TopologyByExample.FortTwoToC.Space)) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic5 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)) : T2Space TopologyByExample.FortTwoToC.Space)) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic20 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact5 fact6 fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space < Cardinal.continuum) :=
  propLogic0 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.FortTwoToC.Space < Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h1 := h1) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (Cardinal.mk TopologyByExample.FortTwoToC.Space < Cardinal.continuum) (Countable TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space < Cardinal.continuum)) fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic3 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact5 fact6 fact7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 (CompactSpace TopologyByExample.FortTwoToC.Space) (WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic12 (RegularSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)) : RegularSpace TopologyByExample.FortTwoToC.Space)) fact6 fact12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic6 (RegularSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact13 fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic22 (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ h2 ↦ («conditional_rule.scattered-ccc-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact15 fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space)) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)) : SequentialSpace TopologyByExample.FortTwoToC.Space)) fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic14 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space)) fact18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space)) fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic24 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) : SeqCompactSpace TopologyByExample.FortTwoToC.Space)) fact5 fact6 fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic25 (Finite TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space)) fact21 fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic12 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space)) fact23 fact6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic52 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(CompletelyNormalSpace TopologyByExample.FortTwoToC.Space))) fact24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 (CompactSpace TopologyByExample.FortTwoToC.Space) (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CountablyCompactSpace TopologyByExample.FortTwoToC.Space)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic28 (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact26 fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (ParacompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) : ParacompactSpace TopologyByExample.FortTwoToC.Space)) fact23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic30 (ParacompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space)) fact29 fact6 fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic31 (Finite TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)) : Finite TopologyByExample.FortTwoToC.Space)) fact21 fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : ¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) :=
  propLogic11 (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space)) fact6 fact31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic14 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space)) fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic32 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space))) fact33 fact6 fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h64 : (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
  have h63 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic48 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) h64 fact19 fact10
  exact h63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FortTwoToC.Space)) : ∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : ¬(IndiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic2 (IndiscreteTopology TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic11 (PreconnectedSpace TopologyByExample.FortTwoToC.Space) (IndiscreteTopology TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FortTwoToC.Space)) : IndiscreteTopology TopologyByExample.FortTwoToC.Space)) fact30 fact37
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) (SecondCountableTopology TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)) fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : ¬(SecondCountableTopology (sp0)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (SecondCountableTopology (sp0)) ↔ (SecondCountableTopology TopologyByExample.Helly.Space) ∧ (SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)))) fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : ¬(Finite (sp0)) :=
  propLogic2 (Finite (sp0)) (SecondCountableTopology (sp0)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp0)) : SecondCountableTopology (sp0))) fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)) : ∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic43 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OpenLongRay)) : (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay))) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologicalSpace.SeparableSpace (sp0)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)))) fact45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : ¬(Countable (sp0)) :=
  propLogic2 (Countable (sp0)) (TopologicalSpace.SeparableSpace (sp0)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp0)) : TopologicalSpace.SeparableSpace (sp0))) fact46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic14 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1) : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum)) fact48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : Cardinal.mk TopologyByExample.OpenLongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.openLongRay
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) = Cardinal.continuum :=
  propLogic14 (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) = Cardinal.continuum) (Cardinal.mk TopologyByExample.OpenLongRay = Cardinal.continuum) (fun h1 ↦ («conditional_rule.one-point-compactification-cardinality-c» (X := (TopologyByExample.OpenLongRay)) (h1 := h1) : Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) = Cardinal.continuum)) fact50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum :=
  propLogic14 (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum) (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OpenLongRay)) (h1 := h1) : Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum)) fact51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic35 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (Cardinal.mk (sp0) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum))) fact49 fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : CompactSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : T2Space TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogic45 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space)) fact54 fact55 fact49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic46 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)) : ((CompactSpace (OnePoint TopologyByExample.OpenLongRay)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h101 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h100 : T2Space TopologyByExample.OpenLongRay := propLogic5 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) h101 fact58
    exact h100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic47 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)) : ((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (T2Space TopologyByExample.OpenLongRay)) ∧ ((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay)) ∧ ((T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (T2Space (OnePoint TopologyByExample.OpenLongRay))))) fact59 fact60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic45 (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum) (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) (T2Space (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.OpenLongRay)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay))) fact57 fact61 fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.WeightAtMostContinuum (sp0)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)))) fact56 fact62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)) : CompletelyNormalSpace TopologyByExample.Helly.Space)) fact64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic2 (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)) : PerfectlyNormalSpace TopologyByExample.Helly.Space)) fact65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)))) fact66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic43 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)) : (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) : SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) fact70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) : FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) fact71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ¬(FirstCountableTopology (sp0)) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (FirstCountableTopology (sp0)) ↔ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)))) fact72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.CountablyTightSpace (sp0)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)))) fact74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(SequentialSpace (sp0)) :=
  propLogic0 (TopologyByExample.CountablyTightSpace (sp0)) (SequentialSpace (sp0)) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (sp0)) : TopologyByExample.CountablyTightSpace (sp0))) fact75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic2 (FrechetUrysohnSpace (sp0)) (SequentialSpace (sp0)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (sp0)) : SequentialSpace (sp0))) fact76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic5 (FirstCountableTopology TopologyByExample.Helly.Space) (FrechetUrysohnSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)) : FrechetUrysohnSpace TopologyByExample.Helly.Space)) fact78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : TopologyByExample.RadialSpace TopologyByExample.Helly.Space :=
  propLogic5 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (TopologyByExample.RadialSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.RadialSpace TopologyByExample.Helly.Space)) fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.CompactHausdorff.longCircle_radial
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : TopologyByExample.RadialSpace (sp0) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.RadialSpace (sp0)) ↔ (TopologyByExample.RadialSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)))) fact80 fact81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic5 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)) : SequentialSpace TopologyByExample.Helly.Space)) fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic5 (CompactSpace TopologyByExample.Helly.Space) (CountablyCompactSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)) : CountablyCompactSpace TopologyByExample.Helly.Space)) fact54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic13 (CountablyCompactSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (SeqCompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)) : SeqCompactSpace TopologyByExample.Helly.Space)) fact83 fact84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic50 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OpenLongRay)) : ((FirstCountableTopology TopologyByExample.OpenLongRay) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay))))) fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : SeqCompactSpace (sp0) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (SeqCompactSpace (sp0)) ↔ (SeqCompactSpace TopologyByExample.Helly.Space) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact85 fact87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : T1Space TopologyByExample.Helly.Space :=
  propLogic14 (T1Space TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)) : T1Space TopologyByExample.Helly.Space)) fact55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic14 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic2 (Countable TopologyByExample.Helly.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)) fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic60 (Countable TopologyByExample.Helly.Space) (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (DiscreteTopology TopologyByExample.Helly.Space) (fun h1 _ ↦ («conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1) : Countable TopologyByExample.Helly.Space)) fact91 fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) :=
  propLogic60 (DiscreteTopology TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.Helly.Space)) : DiscreteTopology TopologyByExample.Helly.Space)) fact83 fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space :=
  propLogic66 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) (T1Space TopologyByExample.Helly.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.Helly.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space)) fact89 fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic37 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp0)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay))))) fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogic52 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) : ¬(Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum))) fact49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h163 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h162 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic14 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) h163 fact58
    exact h162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic61 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)) : ((CompletelyNormalSpace TopologyByExample.OpenLongRay) → (T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay))))) fact98 fact59 fact60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic52 (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.ContainsBetaNat (sp0)) → (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay))))) fact97 fact100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (PerfectlyNormalSpace (sp0)) ↔ (PerfectlyNormalSpace TopologyByExample.Helly.Space) ∧ (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) fact65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic10 (CompletelyNormalSpace TopologyByExample.Helly.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space)) : CompletelyNormalSpace TopologyByExample.Helly.Space)) fact55 fact64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.HereditarilyParacompactSpace (sp0)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (CompletelyNormalSpace (sp0)) ↔ (CompletelyNormalSpace TopologyByExample.Helly.Space) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) fact64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.HereditarilySeparableSpace (sp0)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)))) fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) :=
  propLogic84 (CompactSpace TopologyByExample.Helly.Space) (Countable TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space)) : Countable TopologyByExample.Helly.Space)) fact54 fact55 fact78 fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)))) fact107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic5 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)) : LocallyPathConnectedSpace TopologyByExample.Helly.Space)) fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic14 (LocallyConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)) : LocallyConnectedSpace TopologyByExample.Helly.Space)) fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic28 (LocallyConnectedSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (ZeroDimensionalSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)) : PerfectlyNormalSpace TopologyByExample.Helly.Space)) fact111 fact65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (ZeroDimensionalSpace (sp0)) ↔ (ZeroDimensionalSpace TopologyByExample.Helly.Space) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)))) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic5 (TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space)) fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic14 (PreconnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space)) : PreconnectedSpace TopologyByExample.Helly.Space)) fact115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic5 (CompactSpace TopologyByExample.Helly.Space) (WeaklyLocallyCompactSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)) : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space)) fact54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic12 (RegularSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (WeaklyLocallyCompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)) : RegularSpace TopologyByExample.Helly.Space)) fact55 fact117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : ¬(IndiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic2 (IndiscreteTopology TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.Helly.Space)) : PerfectlyNormalSpace TopologyByExample.Helly.Space)) fact65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : ¬(PreirreducibleSpace TopologyByExample.Helly.Space) :=
  propLogic11 (PreirreducibleSpace TopologyByExample.Helly.Space) (IndiscreteTopology TopologyByExample.Helly.Space) (RegularSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Helly.Space)) : IndiscreteTopology TopologyByExample.Helly.Space)) fact118 fact119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : ¬(ExtremallyDisconnected TopologyByExample.Helly.Space) :=
  propLogic6 (PreconnectedSpace TopologyByExample.Helly.Space) (ExtremallyDisconnected TopologyByExample.Helly.Space) (PreirreducibleSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.Helly.Space)) : PreirreducibleSpace TopologyByExample.Helly.Space)) fact116 fact120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (ExtremallyDisconnected (sp0)) ↔ (ExtremallyDisconnected TopologyByExample.Helly.Space) ∧ (ExtremallyDisconnected (OnePoint TopologyByExample.OpenLongRay)))) fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic2 (Finite TopologyByExample.Helly.Space) (SecondCountableTopology TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)) : SecondCountableTopology TopologyByExample.Helly.Space)) fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(TopologyByExample.FSpace TopologyByExample.Helly.Space) :=
  propLogic62 (CompactSpace TopologyByExample.Helly.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (TopologyByExample.FSpace TopologyByExample.Helly.Space) (Finite TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space)) fact54 fact55 fact123 fact97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.FSpace (sp0)) ↔ (TopologyByExample.FSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay)))) fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h212 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (CompletelyNormalSpace (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp0))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp0))
  have h211 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) h212 fact105
  exact h211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) :=
  propLogic69 (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.Helly.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) fact78 fact66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.DyadicSpace (sp0)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OpenLongRay)))) fact127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) :=
  propLogic6 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.Helly.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) fact91 fact66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.EberleinCompactSpace (sp0)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.Helly.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) fact90 fact66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic40 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.CorsonCompactSpace (sp0)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(PreconnectedSpace (sp0)) :=
  have _h226 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h227 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic57 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((PreconnectedSpace (sp0)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : CompactSpace (sp0) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (CompactSpace (sp0)) ↔ (CompactSpace TopologyByExample.Helly.Space) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact54 fact57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : T2Space (sp0) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (T2Space (sp0)) ↔ (T2Space TopologyByExample.Helly.Space) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)))) fact55 fact61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(SecondCountableTopology (sp1)) :=
  have h238 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h238
  have h239 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h239
  have _h237 : Nonempty (Circle × Circle) := inferInstance
  propLogic19 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((SecondCountableTopology (sp1)) → (SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)))) fact137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ¬(Finite (sp1)) :=
  propLogic2 (Finite (sp1)) (SecondCountableTopology (sp1)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp1)) : SecondCountableTopology (sp1))) fact138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.TodorcevicCorsonCompact.not_ccc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(Countable TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic2 (Countable TopologyByExample.TodorcevicCorsonCompact.Space) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(Countable (sp1)) :=
  have _h247 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h249 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h249
  have h250 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h250
  have _h248 : Nonempty (Circle × Circle) := inferInstance
  propLogic40 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : (Countable (sp1)) ↔ (Countable TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (Countable (Circle × Circle)))) fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum := TopologyByExample.TodorcevicCorsonCompact.cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : T2Space Circle :=
  propLogic5 (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Circle)) : T2Space Circle)) fact146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : FirstCountableTopology Circle :=
  propLogic14 (FirstCountableTopology Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (Circle)) : FirstCountableTopology Circle)) fact146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : Cardinal.mk Circle ≤ Cardinal.continuum :=
  propLogic58 (Cardinal.mk Circle ≤ Cardinal.continuum) (CompactSpace Circle) (FirstCountableTopology Circle) (T2Space Circle) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Circle)) : Cardinal.mk Circle ≤ Cardinal.continuum)) fact145 fact147 fact148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum :=
  propLogic65 (Cardinal.mk Circle ≤ Cardinal.continuum) (Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (Circle)) (h1 := h1) (h2 := h2) : Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum)) fact149 fact149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : Cardinal.mk (sp1) ≤ Cardinal.continuum :=
  propLogic80 (Cardinal.mk (sp1) ≤ Cardinal.continuum) (Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) (h1 := h1) (h2 := h2) : Cardinal.mk (sp1) ≤ Cardinal.continuum)) fact144 fact150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.corsonCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic14 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : T2Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic5 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : T2Space TopologyByExample.TodorcevicCorsonCompact.Space)) fact152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic45 (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space)) fact153 fact154 fact144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : CountablyCompactSpace Circle :=
  propLogic5 (CompactSpace Circle) (CountablyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Circle)) : CountablyCompactSpace Circle)) fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic5 (TopologicalSpace.MetrizableSpace Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)) : TopologyByExample.SigmaLocallyFiniteBase Circle)) fact146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : SecondCountableTopology Circle :=
  propLogic15 (CountablyCompactSpace Circle) (SecondCountableTopology Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)) : SecondCountableTopology Circle)) fact156 fact157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogic5 (SecondCountableTopology Circle) (TopologyByExample.WeightAtMostContinuum Circle) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Circle)) : TopologyByExample.WeightAtMostContinuum Circle)) fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : TopologyByExample.WeightAtMostContinuum (Circle × Circle) :=
  propLogic65 (TopologyByExample.WeightAtMostContinuum Circle) (TopologyByExample.WeightAtMostContinuum (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (Circle)) : TopologyByExample.WeightAtMostContinuum (Circle × Circle))) fact159 fact159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic80 (TopologyByExample.WeightAtMostContinuum (sp1)) (TopologyByExample.WeightAtMostContinuum (Circle × Circle)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : TopologyByExample.WeightAtMostContinuum (sp1))) fact155 fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h283 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h285 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h285
  have h286 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h286
  have _h284 : Nonempty (Circle × Circle) := inferInstance
  propLogic40 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologicalSpace.MetrizableSpace (Circle × Circle)))) fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have h290 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h290
  have h291 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h291
  have _h289 : Nonempty (Circle × Circle) := inferInstance
  propLogic19 _ _ ((«conditional_rule.product-separable-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((TopologicalSpace.SeparableSpace (sp1)) → (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)))) fact141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have h295 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h295
  have h296 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h296
  have _h294 : Nonempty (Circle × Circle) := inferInstance
  propLogic19 _ _ ((«conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ¬(FirstCountableTopology (sp1)) :=
  have h300 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h300
  have h301 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h301
  have _h299 : Nonempty (Circle × Circle) := inferInstance
  propLogic19 _ _ ((«conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((FirstCountableTopology (sp1)) → (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)))) fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : TopologyByExample.EberleinCompactSpace Circle :=
  propLogic15 (CompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Circle)) : TopologyByExample.EberleinCompactSpace Circle)) fact145 fact146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : TopologyByExample.CorsonCompactSpace Circle :=
  propLogic14 (TopologyByExample.CorsonCompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (Circle)) : TopologyByExample.CorsonCompactSpace Circle)) fact167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : TopologyByExample.CorsonCompactSpace (Circle × Circle) :=
  propLogic65 (TopologyByExample.CorsonCompactSpace Circle) (TopologyByExample.CorsonCompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (Circle)) : TopologyByExample.CorsonCompactSpace (Circle × Circle))) fact168 fact168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : TopologyByExample.CorsonCompactSpace (sp1) :=
  propLogic80 (TopologyByExample.CorsonCompactSpace (sp1)) (TopologyByExample.CorsonCompactSpace (Circle × Circle)) (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : TopologyByExample.CorsonCompactSpace (sp1))) fact152 fact169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : FrechetUrysohnSpace (sp1) :=
  propLogic5 (TopologyByExample.CorsonCompactSpace (sp1)) (FrechetUrysohnSpace (sp1)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp1)) : FrechetUrysohnSpace (sp1))) fact170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : SequentialSpace (sp1) :=
  propLogic5 (FrechetUrysohnSpace (sp1)) (SequentialSpace (sp1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (sp1)) : SequentialSpace (sp1))) fact171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic14 (TopologyByExample.CountablyTightSpace (sp1)) (SequentialSpace (sp1)) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (sp1)) : TopologyByExample.CountablyTightSpace (sp1))) fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : TopologyByExample.RadialSpace (sp1) :=
  propLogic5 (FrechetUrysohnSpace (sp1)) (TopologyByExample.RadialSpace (sp1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)) : TopologyByExample.RadialSpace (sp1))) fact171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic5 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic5 (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic5 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic13 (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact176 fact177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : FrechetUrysohnSpace Circle :=
  propLogic5 (FirstCountableTopology Circle) (FrechetUrysohnSpace Circle) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)) : FrechetUrysohnSpace Circle)) fact148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : SequentialSpace Circle :=
  propLogic5 (FrechetUrysohnSpace Circle) (SequentialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)) : SequentialSpace Circle)) fact179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : SeqCompactSpace Circle :=
  propLogic13 (CountablyCompactSpace Circle) (SequentialSpace Circle) (SeqCompactSpace Circle) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)) : SeqCompactSpace Circle)) fact180 fact156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : SeqCompactSpace (Circle × Circle) :=
  propLogic65 (SeqCompactSpace Circle) (SeqCompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (Circle)) : SeqCompactSpace (Circle × Circle))) fact181 fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : SeqCompactSpace (sp1) :=
  propLogic80 (SeqCompactSpace (sp1)) (SeqCompactSpace (Circle × Circle)) (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : SeqCompactSpace (sp1))) fact178 fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : T1Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic14 (T1Space TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : T1Space TopologyByExample.TodorcevicCorsonCompact.Space)) fact154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : ¬(DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic2 (DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic31 (DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact175 fact186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic66 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T1Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact184 fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h346 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h348 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h348
  have h349 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h349
  have _h347 : Nonempty (Circle × Circle) := inferInstance
  propLogic37 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle)) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp1)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle))))) fact188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : T2Space (Circle × Circle) :=
  propLogic65 (T2Space Circle) (T2Space (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)) : T2Space (Circle × Circle))) fact147 fact147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : T2Space (sp1) :=
  propLogic80 (T2Space (sp1)) (T2Space (Circle × Circle)) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : T2Space (sp1))) fact154 fact190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic27 (TopologyByExample.ContainsBetaNat (sp1)) (SeqCompactSpace (sp1)) (T2Space (sp1)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp1)) : ¬(SeqCompactSpace (sp1)))) fact191 fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ¬(PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic28 (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact177 fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : ¬(PerfectlyNormalSpace (sp1)) :=
  have h361 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h361
  have h362 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h362
  have _h360 : Nonempty (Circle × Circle) := inferInstance
  propLogic19 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((PerfectlyNormalSpace (sp1)) → (PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space)))) fact193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : T1Space Circle :=
  propLogic14 (T1Space Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (Circle)) : T1Space Circle)) fact147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : T1Space (Circle × Circle) :=
  propLogic65 (T1Space Circle) (T1Space (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)) : T1Space (Circle × Circle))) fact195 fact195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : FirstCountableTopology (Circle × Circle) :=
  propLogic65 (FirstCountableTopology Circle) (FirstCountableTopology (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)) : FirstCountableTopology (Circle × Circle))) fact148 fact148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : ¬(DiscreteTopology Circle) :=
  propLogic6 (CompactSpace Circle) (DiscreteTopology Circle) (Finite Circle) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (Circle)) : Finite Circle)) fact145 fact198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h375 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic81 _ _ ((«conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)) : ((DiscreteTopology (Circle × Circle)) → (DiscreteTopology Circle)))) fact199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic82 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((T1Space (Circle × Circle)) → (FirstCountableTopology (Circle × Circle)) → (CompletelyNormalSpace (sp1)) → (PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∨ (DiscreteTopology (Circle × Circle))) ∧ ((T1Space TopologyByExample.TodorcevicCorsonCompact.Space) → (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) → (CompletelyNormalSpace (sp1)) → (PerfectlyNormalSpace (Circle × Circle)) ∨ (DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space)))) fact193 fact196 fact197 fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic10 (CompletelyNormalSpace (sp1)) (TopologyByExample.HereditarilyParacompactSpace (sp1)) (T2Space (sp1)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp1)) : CompletelyNormalSpace (sp1))) fact191 fact201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic2 (TopologyByExample.HereditarilySeparableSpace (sp1)) (TopologicalSpace.SeparableSpace (sp1)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (sp1)) : TopologicalSpace.SeparableSpace (sp1))) fact164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h382 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h384 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h384
  have h385 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h385
  have _h383 : Nonempty (Circle × Circle) := inferInstance
  propLogic40 _ _ _ ((«conditional_rule.product-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.ScatteredSpace (Circle × Circle)))) fact185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic5 (TopologyByExample.ArcConnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (Circle)) : TopologyByExample.PathPreconnectedSpace Circle)) fact205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : PreconnectedSpace Circle :=
  propLogic14 (PreconnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (Circle)) : PreconnectedSpace Circle)) fact206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : ¬(Subsingleton Circle) :=
  propLogic0 (Finite Circle) (Subsingleton Circle) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (Circle)) : Finite Circle)) fact198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ¬(PreirreducibleSpace Circle) :=
  propLogic11 (PreirreducibleSpace Circle) (Subsingleton Circle) (T2Space Circle) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Circle)) : Subsingleton Circle)) fact147 fact208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : ¬(IndiscreteTopology Circle) :=
  propLogic0 (PreirreducibleSpace Circle) (IndiscreteTopology Circle) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (Circle)) : PreirreducibleSpace Circle)) fact209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic28 (PreconnectedSpace Circle) (IndiscreteTopology Circle) (ZeroDimensionalSpace Circle) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Circle)) : IndiscreteTopology Circle)) fact207 fact210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h401 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h402 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic79 _ _ ((«conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)) : (ZeroDimensionalSpace (Circle × Circle)) ↔ (ZeroDimensionalSpace Circle) ∧ (ZeroDimensionalSpace Circle))) fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h404 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h406 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h406
  have h407 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h407
  have _h405 : Nonempty (Circle × Circle) := inferInstance
  propLogic33 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : (ZeroDimensionalSpace (sp1)) ↔ (ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (ZeroDimensionalSpace (Circle × Circle)))) fact212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : ¬(ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic11 (ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact154 fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(ExtremallyDisconnected (sp1)) :=
  have h413 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h413
  have h414 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h414
  have _h412 : Nonempty (Circle × Circle) := inferInstance
  propLogic19 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : ((ExtremallyDisconnected (sp1)) → (ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space)))) fact214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : CompletelyRegularSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic14 (CompletelyRegularSpace TopologyByExample.TodorcevicCorsonCompact.Space) (ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CompletelyRegularSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : RegularSpace Circle :=
  propLogic5 (TopologicalSpace.MetrizableSpace Circle) (RegularSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (Circle)) : RegularSpace Circle)) fact146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : WeaklyLocallyCompactSpace Circle :=
  propLogic5 (CompactSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)) : WeaklyLocallyCompactSpace Circle)) fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : CompletelyRegularSpace Circle :=
  propLogic12 (CompletelyRegularSpace Circle) (RegularSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle)) : CompletelyRegularSpace Circle)) fact218 fact219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : CompletelyRegularSpace (Circle × Circle) :=
  propLogic65 (CompletelyRegularSpace Circle) (CompletelyRegularSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-completely-regular.forward» (X := (Circle)) (Y := (Circle)) : CompletelyRegularSpace (Circle × Circle))) fact220 fact220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : CompletelyRegularSpace (sp1) :=
  propLogic80 (CompletelyRegularSpace (sp1)) (CompletelyRegularSpace (Circle × Circle)) (CompletelyRegularSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : CompletelyRegularSpace (sp1))) fact217 fact221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic32 (CompletelyRegularSpace (sp1)) (TopologyByExample.FSpace (sp1)) (TopologyByExample.HasNontrivialConvergentSequence (sp1)) (T2Space (sp1)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (sp1)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp1)))) fact222 fact191 fact189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h431 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (CompletelyNormalSpace (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp1))
  have h430 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) h431 fact201
  exact h430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : ¬(TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  have _h435 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h437 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h437
  have h438 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h438
  have _h436 : Nonempty (Circle × Circle) := inferInstance
  propLogic40 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : (TopologyByExample.DyadicSpace (sp1)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.DyadicSpace (Circle × Circle)))) fact225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  have _h441 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h443 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h443
  have h444 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h444
  have _h442 : Nonempty (Circle × Circle) := inferInstance
  propLogic40 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : (TopologyByExample.EberleinCompactSpace (sp1)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.EberleinCompactSpace (Circle × Circle)))) fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : ¬(IndiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic2 (IndiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) (SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : ¬(PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic11 (PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space) (IndiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) (ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : IndiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact216 fact229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : ¬(PreconnectedSpace (sp1)) :=
  have _h451 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h453 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h453
  have h454 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h454
  have _h452 : Nonempty (Circle × Circle) := inferInstance
  propLogic40 _ _ _ ((«conditional_rule.product-connected» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : (PreconnectedSpace (sp1)) ↔ (PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (PreconnectedSpace (Circle × Circle)))) fact230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : CompactSpace (Circle × Circle) :=
  propLogic65 (CompactSpace Circle) (CompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)) : CompactSpace (Circle × Circle))) fact145 fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : CompactSpace (sp1) :=
  propLogic80 (CompactSpace (sp1)) (CompactSpace (Circle × Circle)) (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) : CompactSpace (sp1))) fact153 fact232
-- 0000000011111100110110000110: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) ∧ (SequentialSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) ∧ (SeqCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space)) := ⟨fact2, fact9, fact7, fact0, fact11, fact14, fact16, fact10, fact17, fact18, fact19, fact20, fact21, fact22, fact25, fact27, fact23, fact24, fact28, fact15, fact30, fact32, fact34, fact35, fact36, fact3, fact4, fact38⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (102448896 : Nat).testBit i.val) :=
  Core.mk_realises 102448896 (dec_false fact2) (dec_false fact9) (dec_false fact7) (dec_false fact0) (dec_false fact11) (dec_false fact14) (dec_false fact16) (dec_false fact10) (dec_true fact17) (dec_true fact18) (dec_true fact19) (dec_true fact20) (dec_true fact21) (dec_true fact22) (dec_false fact25) (dec_false fact27) (dec_true fact23) (dec_true fact24) (dec_false fact28) (dec_true fact15) (dec_true fact30) (dec_false fact32) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_true fact3) (dec_true fact4) (dec_false fact38)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102448896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, ⟨fact5, fact6⟩, realises25⟩
-- 0011000000011100000000000000: sum(helly-space, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (Cardinal.mk ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact42, fact47, fact53, fact63, fact67, fact46, fact69, fact73, fact77, fact76, fact75, fact82, fact88, fact96, fact101, fact102, fact104, fact105, fact106, fact108, fact113, fact122, fact125, fact126, fact128, fact130, fact132, fact133⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (14348 : Nat).testBit i.val) :=
  Core.mk_realises 14348 (dec_false fact42) (dec_false fact47) (dec_true fact53) (dec_true fact63) (dec_false fact67) (dec_false fact46) (dec_false fact69) (dec_false fact73) (dec_false fact77) (dec_false fact76) (dec_false fact75) (dec_true fact82) (dec_true fact88) (dec_true fact96) (dec_false fact101) (dec_false fact102) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact108) (dec_false fact113) (dec_false fact122) (dec_false fact125) (dec_false fact126) (dec_false fact128) (dec_false fact130) (dec_false fact132) (dec_false fact133)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14348 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact134, fact135⟩, realises48⟩
-- 0011000011111100000000000010: product(todorcevic-corson-compact, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (¬(Finite ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (Cardinal.mk ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)), @OrderTopology ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) := ⟨fact139, fact143, fact151, fact161, fact163, fact164, fact165, fact166, fact171, fact172, fact173, fact174, fact183, fact189, fact192, fact194, fact202, fact201, fact203, fact204, fact213, fact215, fact223, fact224, fact226, fact228, fact170, fact231⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) = (fun i ↦ (67125004 : Nat).testBit i.val) :=
  Core.mk_realises 67125004 (dec_false fact139) (dec_false fact143) (dec_true fact151) (dec_true fact161) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_true fact171) (dec_true fact172) (dec_true fact173) (dec_true fact174) (dec_true fact183) (dec_true fact189) (dec_false fact192) (dec_false fact194) (dec_false fact202) (dec_false fact201) (dec_false fact203) (dec_false fact204) (dec_false fact213) (dec_false fact215) (dec_false fact223) (dec_false fact224) (dec_false fact226) (dec_false fact228) (dec_true fact170) (dec_false fact231)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67125004 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)), inferInstance, ⟨fact233, fact191⟩, realises55⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
