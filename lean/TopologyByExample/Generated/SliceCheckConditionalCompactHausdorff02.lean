/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public meta import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Generated.SliceCheckConditionalCompactHausdorffCore
public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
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
# Conditional witness shard 02 for `compact-hausdorff`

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

namespace TopologyByExample.Generated.SliceCheckConditionalCompactHausdorff02
open TopologyByExample.Generated.SliceCheckConditionalCompactHausdorffCore

namespace conditionalProof0
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by exact TopologyByExample.SuslinProductCone.interval_not_separable branchAxiom1
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic8 (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic8 (Finite (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Countable (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic8 (Countable (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic2 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic10 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact6 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk (TopologyByExample.SuslinProductCone.Interval branchAxiom1) ≤ Cardinal.continuum :=
  propLogic11 (Cardinal.mk (TopologyByExample.SuslinProductCone.Interval branchAxiom1) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : Cardinal.mk (TopologyByExample.SuslinProductCone.Interval branchAxiom1) ≤ Cardinal.continuum)) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic12 (Cardinal.mk (TopologyByExample.SuslinProductCone.Interval branchAxiom1) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic22 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact6 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic8 (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic2 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : HereditarilyLindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic3 (HereditarilyLindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : HereditarilyLindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact14 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set (TopologyByExample.SuslinProductCone.Interval branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 (∀ S : Set (Set (TopologyByExample.SuslinProductCone.Interval branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : ∀ S : Set (Set (TopologyByExample.SuslinProductCone.Interval branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FrechetUrysohnSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic2 (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : FrechetUrysohnSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SequentialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic2 (FrechetUrysohnSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SequentialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : SequentialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SequentialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder := by exact TopologyByExample.CompactHausdorff.compactSuslinInterval_linearlyOrderable branchAxiom1
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  first
  | infer_instance
  |
    have h34 : (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) → (TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
    have h33 : TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic2 (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) (TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h34 (fact20 branchAxiom1)
    exact h33
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  first
  | infer_instance
  |
    have h36 : (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) → (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
      intro h1 h2
      let : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
    have h35 : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic13 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h36 (fact20 branchAxiom1) (fact6 branchAxiom1)
    exact h35
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic38 (Finite (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact22 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic17 (CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : ¬(CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  first
  | infer_instance
  |
    have h44 : (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) → (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
      intro h1 h2 h3
      let : CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
      let : FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
    have h43 : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic4 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) h44 (fact0 branchAxiom1) (fact20 branchAxiom1) (fact8 branchAxiom1)
    exact h43
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic8 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic21 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Countable (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : Countable (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact8 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic8 (IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic22 (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact29 branchAxiom1) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic2 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic3 (RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact1 branchAxiom1) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PreirreducibleSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic27 (PreirreducibleSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact33 branchAxiom1) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ExtremallyDisconnected (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic26 (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (ExtremallyDisconnected (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (PreirreducibleSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : PreirreducibleSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact29 branchAxiom1) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.FSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic24 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.FSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Finite (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (h4 := h4) : TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact4 branchAxiom1) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic26 (CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.DyadicSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact24 branchAxiom1) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h67 : (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) → (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    let : PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
  have h66 : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic39 (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h67 (fact29 branchAxiom1) (fact20 branchAxiom1) (fact2 branchAxiom1)
  exact h66
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic6 (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.EberleinCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact38 branchAxiom1)
end conditionalProof0
open conditionalProof0 in
theorem conditionalWitness0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (¬(Finite (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(Countable (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (Cardinal.mk (TopologyByExample.SuslinProductCone.Interval branchAxiom1) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (∀ S : Set (Set (TopologyByExample.SuslinProductCone.Interval branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (FrechetUrysohnSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (SequentialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  ⟨(fact0 branchAxiom1), (fact1 branchAxiom1), (fact4 branchAxiom1), (fact5 branchAxiom1), (fact9 branchAxiom1), (fact10 branchAxiom1), (fact12 branchAxiom1), (fact2 branchAxiom1), (fact16 branchAxiom1), (fact8 branchAxiom1), (fact17 branchAxiom1), (fact18 branchAxiom1), (fact19 branchAxiom1), (fact21 branchAxiom1), (fact22 branchAxiom1), (fact23 branchAxiom1), (fact25 branchAxiom1), (fact7 branchAxiom1), (fact26 branchAxiom1), (fact24 branchAxiom1), (fact27 branchAxiom1), (fact28 branchAxiom1), (fact31 branchAxiom1), (fact35 branchAxiom1), (fact36 branchAxiom1), (fact20 branchAxiom1), (fact37 branchAxiom1), (fact39 branchAxiom1), (fact38 branchAxiom1), (fact29 branchAxiom1)⟩

namespace conditionalProof1
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Finite Bool :=
  have h5 : Finite Bool := inferInstance
  let : Finite Bool := h5
  (by
    let X := Bool
    let h_finite := h5
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace Bool :=
  propLogic0 (CompactSpace Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (Bool)) : CompactSpace Bool)) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (ℕ → Bool) :=
  propLogic40 _ _ ((«conditional_rule.countable-power-compact» (X := (Bool)) : (CompactSpace (ℕ → Bool)) ↔ (CompactSpace Bool))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic41 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (CompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (CompactSpace (ℕ → Bool)))) (fact0 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (Bool)) : TopologicalSpace.MetrizableSpace Bool)) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space Bool :=
  propLogic2 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Bool)) : T2Space Bool)) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (ℕ → Bool) :=
  propLogic40 _ _ ((«conditional_rule.countable-power-t2» (X := (Bool)) : (T2Space (ℕ → Bool)) ↔ (T2Space Bool))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic41 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (T2Space ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (T2Space (ℕ → Bool)))) (fact5 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite (ℕ → Bool)) :=
  propLogic6 (Countable (ℕ → Bool)) (Finite (ℕ → Bool)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (ℕ → Bool)) : Countable (ℕ → Bool))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic42 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (Finite ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (Finite (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (Finite (ℕ → Bool)))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by exact TopologyByExample.SuslinProductCone.interval_not_separable branchAxiom1
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TopologicalSpace.SeparableSpace (ℕ → Bool)))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Countable ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic8 (Countable ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) (TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) : TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic2 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic10 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact17 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk (TopologyByExample.SuslinProductCone.Interval branchAxiom1) ≤ Cardinal.continuum :=
  propLogic11 (Cardinal.mk (TopologyByExample.SuslinProductCone.Interval branchAxiom1) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : Cardinal.mk (TopologyByExample.SuslinProductCone.Interval branchAxiom1) ≤ Cardinal.continuum)) (fact0 branchAxiom1) (fact5 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic0 (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1) : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum)) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) ≤ Cardinal.continuum :=
  propLogic41 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (Cardinal.mk ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) ≤ Cardinal.continuum) ↔ (Cardinal.mk (TopologyByExample.SuslinProductCone.Interval branchAxiom1) ≤ Cardinal.continuum) ∧ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum))) (fact20 branchAxiom1) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic12 (Cardinal.mk (TopologyByExample.SuslinProductCone.Interval branchAxiom1) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact0 branchAxiom1) (fact5 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SecondCountableTopology Bool :=
  propLogic2 (Finite Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (Bool)) : SecondCountableTopology Bool)) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic2 (SecondCountableTopology Bool) (TopologyByExample.WeightAtMostContinuum Bool) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum Bool)) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic2 (TopologyByExample.WeightAtMostContinuum Bool) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum (ℕ → Bool))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic41 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)))) (fact24 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic8 (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic22 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact17 branchAxiom1) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic8 (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace (ℕ → Bool)))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic2 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : HereditarilyLindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic3 (HereditarilyLindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : HereditarilyLindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact34 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set (TopologyByExample.SuslinProductCone.Interval branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 (∀ S : Set (Set (TopologyByExample.SuslinProductCone.Interval branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : ∀ S : Set (Set (TopologyByExample.SuslinProductCone.Interval branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.SeparableSpace Bool :=
  propLogic2 (SecondCountableTopology Bool) (TopologicalSpace.SeparableSpace Bool) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (Bool)) : TopologicalSpace.SeparableSpace Bool)) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic40 _ _ ((«conditional_rule.countable-power-separable» (X := (Bool)) : (TopologicalSpace.SeparableSpace (ℕ → Bool)) ↔ (TopologicalSpace.SeparableSpace Bool))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ → Bool)) : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic41 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (∀ S : Set (Set ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (TopologyByExample.SuslinProductCone.Interval branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) (fact36 branchAxiom1) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology Bool :=
  propLogic0 (FirstCountableTopology Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (Bool)) : FirstCountableTopology Bool)) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (ℕ → Bool) :=
  propLogic40 _ _ ((«conditional_rule.countable-power-first-countable» (X := (Bool)) : (FirstCountableTopology (ℕ → Bool)) ↔ (FirstCountableTopology Bool))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic41 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (FirstCountableTopology ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (FirstCountableTopology (ℕ → Bool)))) (fact19 branchAxiom1) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FrechetUrysohnSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic2 (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : FrechetUrysohnSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FrechetUrysohnSpace (ℕ → Bool) :=
  propLogic2 (FirstCountableTopology (ℕ → Bool)) (FrechetUrysohnSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → Bool)) : FrechetUrysohnSpace (ℕ → Bool))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FrechetUrysohnSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic41 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (FrechetUrysohnSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (FrechetUrysohnSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (FrechetUrysohnSpace (ℕ → Bool)))) (fact44 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SequentialSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic2 (FrechetUrysohnSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) (SequentialSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) : SequentialSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SequentialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic2 (FrechetUrysohnSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SequentialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : SequentialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SequentialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SecondCountableTopology (ℕ → Bool) :=
  propLogic40 _ _ ((«conditional_rule.countable-power-second-countable» (X := (Bool)) : (SecondCountableTopology (ℕ → Bool)) ↔ (SecondCountableTopology Bool))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (SecondCountableTopology (ℕ → Bool)) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)) : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic0 (TopologyByExample.CountablyTightSpace (ℕ → Bool)) (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)) : TopologyByExample.CountablyTightSpace (ℕ → Bool))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyTightSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic41 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (TopologyByExample.CountablyTightSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TopologyByExample.CountablyTightSpace (ℕ → Bool)))) (fact49 branchAxiom1) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder := by exact TopologyByExample.CompactHausdorff.compactSuslinInterval_linearlyOrderable branchAxiom1
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  first
  | infer_instance
  |
    have h98 : (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) → (TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
    have h97 : TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic2 (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) (TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h98 (fact54 branchAxiom1)
    exact h97
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h100 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h99 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic2 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) h100 (fact56 branchAxiom1)
    exact h99
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.RadialSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic41 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (TopologyByExample.RadialSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TopologyByExample.RadialSpace (ℕ → Bool)))) (fact55 branchAxiom1) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  first
  | infer_instance
  |
    have h104 : (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) → (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
      intro h1 h2
      let : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
    have h103 : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic13 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h104 (fact54 branchAxiom1) (fact17 branchAxiom1)
    exact h103
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Countable Bool :=
  propLogic0 (Countable Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Bool)) : Countable Bool)) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace Bool :=
  propLogic44 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)) : SeqCompactSpace Bool)) (fact2 branchAxiom1) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (ℕ → Bool) :=
  propLogic40 _ _ ((«conditional_rule.countable-power-sequentially-compact» (X := (Bool)) : (SeqCompactSpace (ℕ → Bool)) ↔ (SeqCompactSpace Bool))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic41 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (SeqCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (SeqCompactSpace (ℕ → Bool)))) (fact59 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic38 (Finite (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool))) (fact62 branchAxiom1) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic45 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : ((TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) → (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool))))) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic17 (CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : ¬(CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h123 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h122 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) h123 (fact56 branchAxiom1)
    exact h122
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic17 (CompletelyNormalSpace (ℕ → Bool)) (TopologyByExample.ContainsBetaNat (ℕ → Bool)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)) : ¬(CompletelyNormalSpace (ℕ → Bool)))) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic46 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : ((TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) ∧ ((TopologyByExample.ContainsBetaNat (ℕ → Bool)) → (TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) ∧ ((TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) → (TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∨ (TopologyByExample.ContainsBetaNat (ℕ → Bool))))) (fact67 branchAxiom1) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic40 _ _ ((«conditional_rule.countable-power-metrizable» (X := (Bool)) : (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ↔ (TopologicalSpace.MetrizableSpace Bool))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic2 (TopologicalSpace.MetrizableSpace (ℕ → Bool)) (PerfectlyNormalSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)) : PerfectlyNormalSpace (ℕ → Bool))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic41 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (PerfectlyNormalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (PerfectlyNormalSpace (ℕ → Bool)))) (fact18 branchAxiom1) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  first
  | infer_instance
  |
    have h134 : (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) → (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
      intro h1 h2 h3
      let : CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
      let : FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
    have h133 : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic4 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) h134 (fact0 branchAxiom1) (fact54 branchAxiom1) (fact19 branchAxiom1)
    exact h133
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool) :=
  propLogic0 (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) (TopologicalSpace.MetrizableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ → Bool)) : TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic41 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)))) (fact74 branchAxiom1) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic41 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (CompletelyNormalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (CompletelyNormalSpace (ℕ → Bool)))) (fact66 branchAxiom1) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic8 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)))) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Subsingleton Bool) :=
  have h147 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h147
  (by
    let X := Bool
    let h_nontrivial := h147
    exact (not_subsingleton X))
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic47 _ _ ((«conditional_rule.countable-power-scattered» (X := (Bool)) : ((TopologyByExample.ScatteredSpace (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (TopologyByExample.ScatteredSpace (ℕ → Bool))))) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic42 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (TopologyByExample.ScatteredSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace (ℕ → Bool)))) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic8 (IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic22 (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact83 branchAxiom1) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (ZeroDimensionalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (ZeroDimensionalSpace (ℕ → Bool)))) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic28 (Finite (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)) : Finite (ℕ → Bool))) (fact62 branchAxiom1) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic27 (ExtremallyDisconnected (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)) : TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool))) (fact9 branchAxiom1) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ExtremallyDisconnected ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic42 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (ExtremallyDisconnected ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (ExtremallyDisconnected (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (ExtremallyDisconnected (ℕ → Bool)))) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ZeroDimensionalSpace Bool :=
  propLogic2 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)) : ZeroDimensionalSpace Bool)) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace Bool :=
  propLogic0 (CompletelyRegularSpace Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)) : CompletelyRegularSpace Bool)) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic40 _ _ ((«conditional_rule.countable-power-completely-regular» (X := (Bool)) : (CompletelyRegularSpace (ℕ → Bool)) ↔ (CompletelyRegularSpace Bool))) (fact91 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic29 (CompletelyRegularSpace (ℕ → Bool)) (TopologyByExample.FSpace (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)))) (fact92 branchAxiom1) (fact9 branchAxiom1) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.FSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic42 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (TopologyByExample.FSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.FSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TopologyByExample.FSpace (ℕ → Bool)))) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h173 : (((CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ ((CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) _ o.toPreorder) → (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder)) ∧ ((CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
      let Y : Type _ := ℕ → Bool
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ ((CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) _ o.toPreorder) → (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder)) ∧ ((CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)))
    have h172 : ∃ o : LinearOrder ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) _ o.toPreorder := propLogic48 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) _ o.toPreorder) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) h173 (fact0 branchAxiom1) (fact3 branchAxiom1) (fact54 branchAxiom1) (fact56 branchAxiom1)
    exact h172
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic26 (CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.DyadicSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact66 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (TopologyByExample.DyadicSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.DyadicSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TopologyByExample.DyadicSpace (ℕ → Bool)))) (fact96 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h181 : (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) → (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    let : PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
  have h180 : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic39 (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h181 (fact83 branchAxiom1) (fact54 branchAxiom1) (fact14 branchAxiom1)
  exact h180
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic6 (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.EberleinCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (TopologyByExample.EberleinCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.EberleinCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)))) (fact99 branchAxiom1)
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : (TopologyByExample.CorsonCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)))) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PreconnectedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) :=
  have _h187 : Nonempty (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
  have _h188 : Nonempty (ℕ → Bool) := inferInstance
  propLogic49 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (ℕ → Bool)) : ((PreconnectedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) → False)))
end conditionalProof1
open conditionalProof1 in
theorem conditionalWitness1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (CompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ∧ (T2Space ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ∧ (¬(Finite ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) ∧ (¬(Countable ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) ∧ (Cardinal.mk ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) ∧ (∀ S : Set (Set ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ∧ (FrechetUrysohnSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ∧ (SequentialSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ∧ (SeqCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) ∧ (PerfectlyNormalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ∧ (CompletelyNormalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) ∧ (∃ o : LinearOrder ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (ℕ → Bool)))) :=
  ⟨(fact4 branchAxiom1), (fact10 branchAxiom1), (fact13 branchAxiom1), (fact16 branchAxiom1), (fact23 branchAxiom1), (fact28 branchAxiom1), (fact32 branchAxiom1), (fact15 branchAxiom1), (fact40 branchAxiom1), (fact43 branchAxiom1), (fact46 branchAxiom1), (fact47 branchAxiom1), (fact53 branchAxiom1), (fact58 branchAxiom1), (fact63 branchAxiom1), (fact65 branchAxiom1), (fact70 branchAxiom1), (fact73 branchAxiom1), (fact76 branchAxiom1), (fact77 branchAxiom1), (fact79 branchAxiom1), (fact82 branchAxiom1), (fact86 branchAxiom1), (fact89 branchAxiom1), (fact94 branchAxiom1), (fact95 branchAxiom1), (fact97 branchAxiom1), (fact100 branchAxiom1), (fact101 branchAxiom1), (fact102 branchAxiom1)⟩

namespace conditionalProof3
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic50 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (CompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (CompactSpace TopologyByExample.Helly.Space))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic2 (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic2 (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic3 (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ («conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact5 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic0 (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic0 (T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic2 (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : SigmaCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic0 (LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.RealcompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.RealcompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ _ ↦ («conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : TopologyByExample.RealcompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact7 branchAxiom1) (fact10 branchAxiom1) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic2 (TopologyByExample.RealcompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.realcompact-implies-hausdorff» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic50 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (T2Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (T2Space TopologyByExample.Helly.Space))) (fact14 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic6 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) (SecondCountableTopology TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic8 (Finite TopologyByExample.Helly.Space) (SecondCountableTopology TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)) : SecondCountableTopology TopologyByExample.Helly.Space)) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic51 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (Finite ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (Finite (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (Finite TopologyByExample.Helly.Space))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_separableSpace
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic52 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space))) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Countable ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic8 (Countable ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) (TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) : TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic2 (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic10 (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact24 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ≤ Cardinal.continuum :=
  propLogic11 (Cardinal.mk (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : Cardinal.mk (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ≤ Cardinal.continuum)) (fact0 branchAxiom1) (fact14 branchAxiom1) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic0 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1) : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum)) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum :=
  propLogic50 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (Cardinal.mk ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) ↔ (Cardinal.mk (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum))) (fact26 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic12 (Cardinal.mk (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact0 branchAxiom1) (fact14 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogic12 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space)) (fact1 branchAxiom1) (fact15 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic50 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space))) (fact30 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic6 (CompletelyNormalSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)) : CompletelyNormalSpace TopologyByExample.Helly.Space)) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic8 (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)) : PerfectlyNormalSpace TopologyByExample.Helly.Space)) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic51 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : HereditarilyLindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic3 (HereditarilyLindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : HereditarilyLindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact12 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 (∀ S : Set (Set (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : ∀ S : Set (Set (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic50 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (∀ S : Set (Set ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) (fact38 branchAxiom1) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic50 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (FirstCountableTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (FirstCountableTopology TopologyByExample.Helly.Space))) (fact25 branchAxiom1) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic2 (FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic2 (FirstCountableTopology TopologyByExample.Helly.Space) (FrechetUrysohnSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)) : FrechetUrysohnSpace TopologyByExample.Helly.Space)) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FrechetUrysohnSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic50 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (FrechetUrysohnSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (FrechetUrysohnSpace TopologyByExample.Helly.Space))) (fact44 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SequentialSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic2 (FrechetUrysohnSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) (SequentialSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) : SequentialSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic2 (FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic0 (TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic2 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)) : SequentialSpace TopologyByExample.Helly.Space)) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space)) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyTightSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic50 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.CountablyTightSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space))) (fact49 branchAxiom1) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.RadialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic2 (FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.RadialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : TopologyByExample.RadialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.RadialSpace TopologyByExample.Helly.Space :=
  propLogic2 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (TopologyByExample.RadialSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.RadialSpace TopologyByExample.Helly.Space)) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.RadialSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic50 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.RadialSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (TopologyByExample.RadialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.RadialSpace TopologyByExample.Helly.Space))) (fact53 branchAxiom1) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic13 (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact48 branchAxiom1) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 (CompactSpace TopologyByExample.Helly.Space) (CountablyCompactSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)) : CountablyCompactSpace TopologyByExample.Helly.Space)) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic13 (CountablyCompactSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (SeqCompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)) : SeqCompactSpace TopologyByExample.Helly.Space)) (fact50 branchAxiom1) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic50 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (SeqCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (SeqCompactSpace TopologyByExample.Helly.Space))) (fact56 branchAxiom1) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space TopologyByExample.Helly.Space :=
  propLogic0 (T1Space TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)) : T1Space TopologyByExample.Helly.Space)) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic8 (Countable TopologyByExample.Helly.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic14 (Countable TopologyByExample.Helly.Space) (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (DiscreteTopology TopologyByExample.Helly.Space) (fun h1 _ ↦ («conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1) : Countable TopologyByExample.Helly.Space)) (fact40 branchAxiom1) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) :=
  propLogic14 (DiscreteTopology TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.Helly.Space)) : DiscreteTopology TopologyByExample.Helly.Space)) (fact50 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space :=
  propLogic15 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) (T1Space TopologyByExample.Helly.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.Helly.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space)) (fact60 branchAxiom1) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic53 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) → (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) → (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space)))) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic17 (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : ¬(CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogic17 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) : ¬(Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic54 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) → (TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ ((TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) → (TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space)))) (fact66 branchAxiom1) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PerfectlyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic51 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (PerfectlyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (PerfectlyNormalSpace TopologyByExample.Helly.Space))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic19 (CompletelyNormalSpace TopologyByExample.Helly.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space)) : CompletelyNormalSpace TopologyByExample.Helly.Space)) (fact15 branchAxiom1) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic51 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space))) (fact70 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompletelyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic51 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (CompletelyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (CompletelyNormalSpace TopologyByExample.Helly.Space))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic51 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) :=
  propLogic21 (CompactSpace TopologyByExample.Helly.Space) (Countable TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space)) : Countable TopologyByExample.Helly.Space)) (fact1 branchAxiom1) (fact15 branchAxiom1) (fact42 branchAxiom1) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic51 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.ScatteredSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic2 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)) : LocallyPathConnectedSpace TopologyByExample.Helly.Space)) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic0 (LocallyConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)) : LocallyConnectedSpace TopologyByExample.Helly.Space)) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic22 (LocallyConnectedSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (ZeroDimensionalSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)) : PerfectlyNormalSpace TopologyByExample.Helly.Space)) (fact78 branchAxiom1) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic51 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (ZeroDimensionalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (ZeroDimensionalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (ZeroDimensionalSpace TopologyByExample.Helly.Space))) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic2 (TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space)) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic0 (PreconnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space)) : PreconnectedSpace TopologyByExample.Helly.Space)) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 (CompactSpace TopologyByExample.Helly.Space) (WeaklyLocallyCompactSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)) : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space)) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace TopologyByExample.Helly.Space :=
  propLogic3 (RegularSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (WeaklyLocallyCompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)) : RegularSpace TopologyByExample.Helly.Space)) (fact15 branchAxiom1) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(IndiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic8 (IndiscreteTopology TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.Helly.Space)) : PerfectlyNormalSpace TopologyByExample.Helly.Space)) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PreirreducibleSpace TopologyByExample.Helly.Space) :=
  propLogic27 (PreirreducibleSpace TopologyByExample.Helly.Space) (IndiscreteTopology TopologyByExample.Helly.Space) (RegularSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Helly.Space)) : IndiscreteTopology TopologyByExample.Helly.Space)) (fact85 branchAxiom1) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ExtremallyDisconnected TopologyByExample.Helly.Space) :=
  propLogic26 (PreconnectedSpace TopologyByExample.Helly.Space) (ExtremallyDisconnected TopologyByExample.Helly.Space) (PreirreducibleSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.Helly.Space)) : PreirreducibleSpace TopologyByExample.Helly.Space)) (fact83 branchAxiom1) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ExtremallyDisconnected ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic51 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (ExtremallyDisconnected ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (ExtremallyDisconnected (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (ExtremallyDisconnected TopologyByExample.Helly.Space))) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.FSpace TopologyByExample.Helly.Space) :=
  propLogic24 (CompactSpace TopologyByExample.Helly.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (TopologyByExample.FSpace TopologyByExample.Helly.Space) (Finite TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space)) (fact1 branchAxiom1) (fact15 branchAxiom1) (fact19 branchAxiom1) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.FSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic51 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.FSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (TopologyByExample.FSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.FSpace TopologyByExample.Helly.Space))) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := by
  have h161 : (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.Helly.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.Helly.Space)
  have h160 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := propLogic6 (CompletelyNormalSpace TopologyByExample.Helly.Space) (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) h161 (fact33 branchAxiom1)
  exact h160
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(∃ o : LinearOrder ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder) :=
  propLogic7 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : ((CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (CompactSpace TopologyByExample.Helly.Space) → (∃ o : LinearOrder (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1), @OrderTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) → (∃ o : LinearOrder ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ ((CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (CompactSpace TopologyByExample.Helly.Space) → (∃ o : LinearOrder ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder) → (∃ o : LinearOrder (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1), @OrderTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) _ o.toPreorder)) ∧ ((CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (CompactSpace TopologyByExample.Helly.Space) → (∃ o : LinearOrder ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder)))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact92 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) :=
  propLogic23 (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.Helly.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) (fact42 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic51 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.DyadicSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (TopologyByExample.DyadicSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space))) (fact94 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) :=
  propLogic26 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.Helly.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) (fact40 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic51 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.EberleinCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (TopologyByExample.EberleinCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space))) (fact96 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) :=
  propLogic27 (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.Helly.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) (fact39 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic51 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.CorsonCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ↔ (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space))) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PreconnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  have _h176 : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
  have _h177 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic49 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space)) : ((PreconnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) → False)))
end conditionalProof3
open conditionalProof3 in
theorem conditionalWitness3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (CompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (T2Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(Finite ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (Cardinal.mk ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (FrechetUrysohnSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (SequentialSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) :=
  ⟨(fact2 branchAxiom1), (fact16 branchAxiom1), (fact20 branchAxiom1), (fact23 branchAxiom1), (fact29 branchAxiom1), (fact32 branchAxiom1), (fact36 branchAxiom1), (fact22 branchAxiom1), (fact41 branchAxiom1), (fact43 branchAxiom1), (fact46 branchAxiom1), (fact47 branchAxiom1), (fact52 branchAxiom1), (fact55 branchAxiom1), (fact59 branchAxiom1), (fact65 branchAxiom1), (fact68 branchAxiom1), (fact69 branchAxiom1), (fact71 branchAxiom1), (fact72 branchAxiom1), (fact73 branchAxiom1), (fact75 branchAxiom1), (fact80 branchAxiom1), (fact89 branchAxiom1), (fact91 branchAxiom1), (fact93 branchAxiom1), (fact95 branchAxiom1), (fact97 branchAxiom1), (fact99 branchAxiom1), (fact100 branchAxiom1)⟩

end TopologyByExample.Generated.SliceCheckConditionalCompactHausdorff02
