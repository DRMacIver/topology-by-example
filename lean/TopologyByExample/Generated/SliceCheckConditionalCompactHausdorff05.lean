/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public meta import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Generated.SliceCheckConditionalCompactHausdorffCore
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.FilippovDisk
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
# Conditional witness shard 05 for `compact-hausdorff`

GENERATED by `tools/gen_content_check.py` from `content/`. Do not edit by hand.

The generator was written by Codex (OpenAI's AI model) and Gemini (Google's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

set_option linter.style.longLine false
set_option linter.longDeclaration false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unusedVariables false
set_option maxRecDepth 20000
set_option Elab.async false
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

open Set Filter Topology Cardinal

namespace TopologyByExample.Generated.SliceCheckConditionalCompactHausdorff05
open TopologyByExample.Generated.SliceCheckConditionalCompactHausdorffCore

namespace conditionalProof8
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.FilippovDisk branchAxiom1) := TopologyByExample.FilippovDisk.compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.FilippovDisk branchAxiom1) := TopologyByExample.FilippovDisk.t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(∃ o : LinearOrder (TopologyByExample.FilippovDisk branchAxiom1), @OrderTopology (TopologyByExample.FilippovDisk branchAxiom1) _ o.toPreorder) := TopologyByExample.CompactHausdorff.filippovDisk_not_linearlyOrderable branchAxiom1
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Countable (TopologyByExample.FilippovDisk branchAxiom1)) :=
  propLogic37 (CompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) (Countable (TopologyByExample.FilippovDisk branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.FilippovDisk branchAxiom1), @OrderTopology (TopologyByExample.FilippovDisk branchAxiom1) _ o.toPreorder) (T2Space (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ _ _ ↦ («conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : ∃ o : LinearOrder (TopologyByExample.FilippovDisk branchAxiom1), @OrderTopology (TopologyByExample.FilippovDisk branchAxiom1) _ o.toPreorder)) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Finite (TopologyByExample.FilippovDisk branchAxiom1)) :=
  propLogic6 (Countable (TopologyByExample.FilippovDisk branchAxiom1)) (Finite (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : Countable (TopologyByExample.FilippovDisk branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : CountablyCompactSpace (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic2 (CompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) (CountablyCompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : CountablyCompactSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : PerfectlyNormalSpace (TopologyByExample.FilippovDisk branchAxiom1) := TopologyByExample.FilippovDisk.perfectlyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic10 (CountablyCompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) (FirstCountableTopology (TopologyByExample.FilippovDisk branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : FirstCountableTopology (TopologyByExample.FilippovDisk branchAxiom1))) (fact5 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.FilippovDisk branchAxiom1) ≤ Cardinal.continuum :=
  propLogic11 (Cardinal.mk (TopologyByExample.FilippovDisk branchAxiom1) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) (FirstCountableTopology (TopologyByExample.FilippovDisk branchAxiom1)) (T2Space (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : Cardinal.mk (TopologyByExample.FilippovDisk branchAxiom1) ≤ Cardinal.continuum)) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.FilippovDisk branchAxiom1) := TopologyByExample.CompactHausdorff.filippovDisk_hereditarilySeparable branchAxiom1
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic2 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.FilippovDisk branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : TopologicalSpace.SeparableSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : WeaklyLocallyCompactSpace (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic2 (CompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : WeaklyLocallyCompactSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : RegularSpace (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic3 (RegularSpace (TopologyByExample.FilippovDisk branchAxiom1)) (T2Space (TopologyByExample.FilippovDisk branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : RegularSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact1 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic13 (RegularSpace (TopologyByExample.FilippovDisk branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.FilippovDisk branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.FilippovDisk branchAxiom1))) (fact10 branchAxiom1) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FilippovDisk branchAxiom1)) := TopologyByExample.FilippovDisk.not_metrizableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∀ S : Set (Set (TopologyByExample.FilippovDisk branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 (∀ S : Set (Set (TopologyByExample.FilippovDisk branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : ∀ S : Set (Set (TopologyByExample.FilippovDisk branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : FrechetUrysohnSpace (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic2 (FirstCountableTopology (TopologyByExample.FilippovDisk branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : FrechetUrysohnSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : SequentialSpace (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic2 (FrechetUrysohnSpace (TopologyByExample.FilippovDisk branchAxiom1)) (SequentialSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : SequentialSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic0 (TopologyByExample.CountablyTightSpace (TopologyByExample.FilippovDisk branchAxiom1)) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : TopologyByExample.CountablyTightSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.RadialSpace (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic2 (FrechetUrysohnSpace (TopologyByExample.FilippovDisk branchAxiom1)) (TopologyByExample.RadialSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : TopologyByExample.RadialSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : SeqCompactSpace (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic13 (CountablyCompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) (SequentialSpace (TopologyByExample.FilippovDisk branchAxiom1)) (SeqCompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : SeqCompactSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact17 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T1Space (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic0 (T1Space (TopologyByExample.FilippovDisk branchAxiom1)) (T2Space (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : T1Space (TopologyByExample.FilippovDisk branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : LocallyPathConnectedSpace (TopologyByExample.FilippovDisk branchAxiom1) := TopologyByExample.FilippovDisk.locallyPathConnectedSpace branchAxiom1
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(DiscreteTopology (TopologyByExample.FilippovDisk branchAxiom1)) :=
  propLogic8 (DiscreteTopology (TopologyByExample.FilippovDisk branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : TopologicalSpace.MetrizableSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.FilippovDisk branchAxiom1)) :=
  propLogic28 (DiscreteTopology (TopologyByExample.FilippovDisk branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.FilippovDisk branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : DiscreteTopology (TopologyByExample.FilippovDisk branchAxiom1))) (fact22 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.FilippovDisk branchAxiom1)) :=
  propLogic8 (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.FilippovDisk branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic15 (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FilippovDisk branchAxiom1)) (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.FilippovDisk branchAxiom1)) (T1Space (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.FilippovDisk branchAxiom1)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact21 branchAxiom1) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyNormalSpace (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.FilippovDisk branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : CompletelyNormalSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.FilippovDisk branchAxiom1)) :=
  propLogic17 (CompletelyNormalSpace (TopologyByExample.FilippovDisk branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : ¬(CompletelyNormalSpace (TopologyByExample.FilippovDisk branchAxiom1)))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : SigmaCompactSpace (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic2 (CompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) (SigmaCompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : SigmaCompactSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : LindelofSpace (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic0 (LindelofSpace (TopologyByExample.FilippovDisk branchAxiom1)) (SigmaCompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : LindelofSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : HereditarilyLindelofSpace (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic3 (HereditarilyLindelofSpace (TopologyByExample.FilippovDisk branchAxiom1)) (LindelofSpace (TopologyByExample.FilippovDisk branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : HereditarilyLindelofSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact30 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic10 (HereditarilyLindelofSpace (TopologyByExample.FilippovDisk branchAxiom1)) (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) (RegularSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ _ ↦ («conditional_rule.hereditarily-lindelof-regular-implies-hereditarily-paracompact» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact31 branchAxiom1) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic55 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.FilippovDisk branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.FilippovDisk branchAxiom1)) (T2Space (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ _ ↦ («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact1 branchAxiom1) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.FilippovDisk branchAxiom1)) :=
  propLogic14 (DiscreteTopology (TopologyByExample.FilippovDisk branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.FilippovDisk branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : DiscreteTopology (TopologyByExample.FilippovDisk branchAxiom1))) (fact33 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : LocallyConnectedSpace (TopologyByExample.FilippovDisk branchAxiom1) :=
  propLogic0 (LocallyConnectedSpace (TopologyByExample.FilippovDisk branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ ↦ («conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : LocallyConnectedSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(AlexandrovDiscrete (TopologyByExample.FilippovDisk branchAxiom1)) :=
  propLogic27 (AlexandrovDiscrete (TopologyByExample.FilippovDisk branchAxiom1)) (DiscreteTopology (TopologyByExample.FilippovDisk branchAxiom1)) (T1Space (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ _ ↦ («conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : DiscreteTopology (TopologyByExample.FilippovDisk branchAxiom1))) (fact21 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace (TopologyByExample.FilippovDisk branchAxiom1)) :=
  propLogic14 (AlexandrovDiscrete (TopologyByExample.FilippovDisk branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.FilippovDisk branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : AlexandrovDiscrete (TopologyByExample.FilippovDisk branchAxiom1))) (fact35 branchAxiom1) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.FilippovDisk branchAxiom1) := TopologyByExample.FilippovDisk.preconnectedSpace branchAxiom1
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace (TopologyByExample.FilippovDisk branchAxiom1)) :=
  propLogic22 (PreconnectedSpace (TopologyByExample.FilippovDisk branchAxiom1)) (DiscreteTopology (TopologyByExample.FilippovDisk branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : DiscreteTopology (TopologyByExample.FilippovDisk branchAxiom1))) (fact38 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TotallySeparatedSpace (TopologyByExample.FilippovDisk branchAxiom1)) :=
  propLogic6 (TotallyDisconnectedSpace (TopologyByExample.FilippovDisk branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : TotallyDisconnectedSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ExtremallyDisconnected (TopologyByExample.FilippovDisk branchAxiom1)) :=
  propLogic23 (ExtremallyDisconnected (TopologyByExample.FilippovDisk branchAxiom1)) (T2Space (TopologyByExample.FilippovDisk branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : TotallySeparatedSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact1 branchAxiom1) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.FSpace (TopologyByExample.FilippovDisk branchAxiom1)) :=
  propLogic24 (CompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.FilippovDisk branchAxiom1)) (TopologyByExample.FSpace (TopologyByExample.FilippovDisk branchAxiom1)) (Finite (TopologyByExample.FilippovDisk branchAxiom1)) (T2Space (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.FilippovDisk branchAxiom1)) (h4 := h4) : TopologyByExample.ContainsBetaNat (TopologyByExample.FilippovDisk branchAxiom1))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact4 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.FilippovDisk branchAxiom1)) :=
  propLogic26 (CompletelyNormalSpace (TopologyByExample.FilippovDisk branchAxiom1)) (TopologyByExample.DyadicSpace (TopologyByExample.FilippovDisk branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ _ ↦ («conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : TopologicalSpace.MetrizableSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact27 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) :=
  propLogic26 (∀ S : Set (Set (TopologyByExample.FilippovDisk branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.FilippovDisk branchAxiom1)) (h2 := h2) : TopologicalSpace.MetrizableSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact15 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) :=
  propLogic27 (TopologyByExample.CorsonCompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.FilippovDisk branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.FilippovDisk branchAxiom1)) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.FilippovDisk branchAxiom1)) : TopologicalSpace.MetrizableSpace (TopologyByExample.FilippovDisk branchAxiom1))) (fact10 branchAxiom1) (fact14 branchAxiom1)
end conditionalProof8
open conditionalProof8 in
theorem conditionalWitness8 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : (CompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) ∧ (T2Space (TopologyByExample.FilippovDisk branchAxiom1)) ∧ (¬(Finite (TopologyByExample.FilippovDisk branchAxiom1))) ∧ (¬(Countable (TopologyByExample.FilippovDisk branchAxiom1))) ∧ (Cardinal.mk (TopologyByExample.FilippovDisk branchAxiom1) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.FilippovDisk branchAxiom1)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FilippovDisk branchAxiom1))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.FilippovDisk branchAxiom1)) ∧ (∀ S : Set (Set (TopologyByExample.FilippovDisk branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (TopologyByExample.FilippovDisk branchAxiom1)) ∧ (FrechetUrysohnSpace (TopologyByExample.FilippovDisk branchAxiom1)) ∧ (SequentialSpace (TopologyByExample.FilippovDisk branchAxiom1)) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.FilippovDisk branchAxiom1)) ∧ (TopologyByExample.RadialSpace (TopologyByExample.FilippovDisk branchAxiom1)) ∧ (SeqCompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FilippovDisk branchAxiom1)) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.FilippovDisk branchAxiom1))) ∧ (PerfectlyNormalSpace (TopologyByExample.FilippovDisk branchAxiom1)) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.FilippovDisk branchAxiom1)) ∧ (CompletelyNormalSpace (TopologyByExample.FilippovDisk branchAxiom1)) ∧ (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.FilippovDisk branchAxiom1)) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.FilippovDisk branchAxiom1))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.FilippovDisk branchAxiom1))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.FilippovDisk branchAxiom1))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.FilippovDisk branchAxiom1))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.FilippovDisk branchAxiom1), @OrderTopology (TopologyByExample.FilippovDisk branchAxiom1) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.FilippovDisk branchAxiom1))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.FilippovDisk branchAxiom1))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.FilippovDisk branchAxiom1))) ∧ (PreconnectedSpace (TopologyByExample.FilippovDisk branchAxiom1)) :=
  ⟨(fact0 branchAxiom1), (fact1 branchAxiom1), (fact4 branchAxiom1), (fact3 branchAxiom1), (fact8 branchAxiom1), (fact13 branchAxiom1), (fact14 branchAxiom1), (fact10 branchAxiom1), (fact15 branchAxiom1), (fact7 branchAxiom1), (fact16 branchAxiom1), (fact17 branchAxiom1), (fact18 branchAxiom1), (fact19 branchAxiom1), (fact20 branchAxiom1), (fact26 branchAxiom1), (fact28 branchAxiom1), (fact6 branchAxiom1), (fact32 branchAxiom1), (fact27 branchAxiom1), (fact9 branchAxiom1), (fact34 branchAxiom1), (fact37 branchAxiom1), (fact41 branchAxiom1), (fact42 branchAxiom1), (fact2 branchAxiom1), (fact43 branchAxiom1), (fact44 branchAxiom1), (fact45 branchAxiom1), (fact38 branchAxiom1)⟩

end TopologyByExample.Generated.SliceCheckConditionalCompactHausdorff05
