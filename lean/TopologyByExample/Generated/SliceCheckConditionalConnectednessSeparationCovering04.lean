/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib
public meta import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCoveringCore
public import TopologyByExample.Axioms.ClubGuessingStar
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.GoodManifoldConstruction
public import TopologyByExample.Spaces.GoodManifoldProperties
public import TopologyByExample.Spaces.NyikosDowker
public import TopologyByExample.Spaces.NyikosPublicationResults
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.PseudoArcEndpoints
public import TopologyByExample.Spaces.PseudoArcProperties
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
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
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferAttachment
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
public import TopologyByExample.Theorems.SquareConeArcs
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets

/-!
# Conditional witness shard 04 for `connectedness-separation-covering`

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

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCovering04
open TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCoveringCore

namespace conditionalProof8
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h3 : (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h2 : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic0 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h3 (fact0 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.PseudoArcConstruction.Space := by
  have h6 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) → (T1Space TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := h1
    exact («conditional_rule.totally-path-disconnected-implies-t1» (X := X) : T1Space TopologyByExample.PseudoArcConstruction.Space)
  have h5 : T1Space TopologyByExample.PseudoArcConstruction.Space := propLogic1 (T1Space TopologyByExample.PseudoArcConstruction.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) h6 (fact2 branchAxiom1)
  exact h5
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space TopologyByExample.PseudoArcConstruction.Space := by
  have h7 : (T1Space TopologyByExample.PseudoArcConstruction.Space) → (T0Space TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1
    let : T1Space TopologyByExample.PseudoArcConstruction.Space := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.PseudoArcConstruction.Space)
  have h4 : T0Space TopologyByExample.PseudoArcConstruction.Space := propLogic1 (T0Space TopologyByExample.PseudoArcConstruction.Space) (T1Space TopologyByExample.PseudoArcConstruction.Space) h7 (fact3 branchAxiom1)
  exact h4
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := by
  have h8 : ((T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T0Space TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T0Space TopologyByExample.PseudoArcConstruction.Space))
  have h1 : T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := propLogic3 (T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space TopologyByExample.PseudoArcConstruction.Space) h8 (fact1 branchAxiom1) (fact4 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h11 : (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h10 : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic1 (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h11 (fact6 branchAxiom1)
  exact h10
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := by
  have h12 : ((T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T1Space TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T1Space TopologyByExample.PseudoArcConstruction.Space))
  have h9 : T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := propLogic3 (T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T1Space TopologyByExample.PseudoArcConstruction.Space) h12 (fact7 branchAxiom1) (fact3 branchAxiom1)
  exact h9
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.PseudoArcConstruction.Space := by
  have h15 : (TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space) → (T2Space TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.PseudoArcConstruction.Space)
  have h14 : T2Space TopologyByExample.PseudoArcConstruction.Space := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space) (T2Space TopologyByExample.PseudoArcConstruction.Space) h15 (fact9 branchAxiom1)
  exact h14
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := by
  have h16 : ((T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T2Space TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T2Space TopologyByExample.PseudoArcConstruction.Space))
  have h13 : T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := propLogic3 (T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space TopologyByExample.PseudoArcConstruction.Space) h16 (fact6 branchAxiom1) (fact10 branchAxiom1)
  exact h13
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h20 : (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := X) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h19 : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic4 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h20 (fact6 branchAxiom1) (fact12 branchAxiom1)
  exact h19
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h21 : (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.t0-regular-implies-urysohn» (X := X) : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h18 : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic5 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h21 (fact1 branchAxiom1) (fact13 branchAxiom1)
  exact h18
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space := by
  have h25 : (TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space) → (TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := h1
    exact («conditional_rule.metrizable-implies-submetrizable» (X := X) : TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space)
  have h24 : TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space) (TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space) h25 (fact9 branchAxiom1)
  exact h24
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space := by
  have h26 : (TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1
    let : TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space := h1
    exact («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space)
  have h23 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space := propLogic1 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space) (TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space) h26 (fact15 branchAxiom1)
  exact h23
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space TopologyByExample.PseudoArcConstruction.Space := by
  have h27 : (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space) → (T25Space TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space TopologyByExample.PseudoArcConstruction.Space)
  have h22 : T25Space TopologyByExample.PseudoArcConstruction.Space := propLogic0 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space) (T25Space TopologyByExample.PseudoArcConstruction.Space) h27 (fact16 branchAxiom1)
  exact h22
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := by
  have h28 : ((T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T25Space TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-urysohn» (X := X) (Y := Y) : (T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T25Space TopologyByExample.PseudoArcConstruction.Space))
  have h17 : T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := propLogic3 (T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T25Space TopologyByExample.PseudoArcConstruction.Space) h28 (fact14 branchAxiom1) (fact17 branchAxiom1)
  exact h17
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h32 : (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h31 : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic1 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h32 (fact19 branchAxiom1)
  exact h31
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h33 : (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h30 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic6 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h33 (fact20 branchAxiom1) (fact1 branchAxiom1)
  exact h30
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := by
  have h34 : ((TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-functionally-hausdorff» (X := X) (Y := Y) : (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space))
  have h29 : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := propLogic3 (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space) h34 (fact21 branchAxiom1) (fact16 branchAxiom1)
  exact h29
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace TopologyByExample.PseudoArcConstruction.Space := by
  have h37 : (TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space) → (RegularSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace TopologyByExample.PseudoArcConstruction.Space)
  have h36 : RegularSpace TopologyByExample.PseudoArcConstruction.Space := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space) (RegularSpace TopologyByExample.PseudoArcConstruction.Space) h37 (fact9 branchAxiom1)
  exact h36
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := by
  have h38 : ((RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (RegularSpace TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-regular» (X := X) (Y := Y) : (RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (RegularSpace TopologyByExample.PseudoArcConstruction.Space))
  have h35 : RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := propLogic3 (RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (RegularSpace TopologyByExample.PseudoArcConstruction.Space) h38 (fact13 branchAxiom1) (fact23 branchAxiom1)
  exact h35
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space := by
  have h42 : (CompactSpace TopologyByExample.PseudoArcConstruction.Space) → (WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1
    let : CompactSpace TopologyByExample.PseudoArcConstruction.Space := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space)
  have h41 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space := propLogic0 (CompactSpace TopologyByExample.PseudoArcConstruction.Space) (WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space) h42 (fact25 branchAxiom1)
  exact h41
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space := by
  have h43 : (RegularSpace TopologyByExample.PseudoArcConstruction.Space) → (WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space) → (CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : RegularSpace TopologyByExample.PseudoArcConstruction.Space := h1
    let : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space := h2
    exact («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space)
  have h40 : CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space := propLogic4 (CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space) (RegularSpace TopologyByExample.PseudoArcConstruction.Space) (WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space) h43 (fact23 branchAxiom1) (fact26 branchAxiom1)
  exact h40
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := by
  have h44 : ((CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space))
  have h39 : CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := propLogic3 (CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space) h44 (fact20 branchAxiom1) (fact27 branchAxiom1)
  exact h39
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h47 : (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h46 : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic0 (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h47 (fact29 branchAxiom1)
  exact h46
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace TopologyByExample.PseudoArcConstruction.Space := by
  have h49 : (CompactSpace TopologyByExample.PseudoArcConstruction.Space) → (T2Space TopologyByExample.PseudoArcConstruction.Space) → (NormalSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : CompactSpace TopologyByExample.PseudoArcConstruction.Space := h1
    let : T2Space TopologyByExample.PseudoArcConstruction.Space := h2
    exact («conditional_rule.compact-t2-implies-normal» (X := X) : NormalSpace TopologyByExample.PseudoArcConstruction.Space)
  have h48 : NormalSpace TopologyByExample.PseudoArcConstruction.Space := propLogic6 (CompactSpace TopologyByExample.PseudoArcConstruction.Space) (NormalSpace TopologyByExample.PseudoArcConstruction.Space) (T2Space TopologyByExample.PseudoArcConstruction.Space) h49 (fact25 branchAxiom1) (fact10 branchAxiom1)
  exact h48
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := by
  have h50 : ((NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (NormalSpace TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-normal» (X := X) (Y := Y) : (NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (NormalSpace TopologyByExample.PseudoArcConstruction.Space))
  have h45 : NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := propLogic3 (NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (NormalSpace TopologyByExample.PseudoArcConstruction.Space) h50 (fact30 branchAxiom1) (fact31 branchAxiom1)
  exact h45
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space := by
  have h54 : (TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space) → (PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space)
  have h53 : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space) (PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space) h54 (fact9 branchAxiom1)
  exact h53
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space := by
  have h55 : (PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space) → (CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1
    let : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space)
  have h52 : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space := propLogic1 (CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space) (PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space) h55 (fact33 branchAxiom1)
  exact h52
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := by
  have h56 : ((CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-completely-normal» (X := X) (Y := Y) : (CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space))
  have h51 : CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := propLogic3 (CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space) h56 (fact29 branchAxiom1) (fact34 branchAxiom1)
  exact h51
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by exact TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace _ _
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h60 : (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h59 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic7 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h60 (fact36 branchAxiom1)
  exact h59
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h61 : (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h58 : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic7 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h61 (fact37 branchAxiom1)
  exact h58
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
  have h62 : ((PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-perfectly-normal» (X := X) (Y := Y) : (PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space))
  have h57 : ¬(PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := propLogic8 (PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space) h62 (fact38 branchAxiom1)
  exact h57
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
  have h64 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  have h65 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  have h66 : (((PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) → False)) := by
    clear * - h64 h65
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    let : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := h64
    let : Nonempty TopologyByExample.PseudoArcConstruction.Space := h65
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) → False))
  have h63 : ¬(PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := propLogic9 (PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) h66
  exact h63
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
  have h68 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  have h69 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  have h70 : (((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) → False)) := by
    clear * - h68 h69
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    let : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := h68
    let : Nonempty TopologyByExample.PseudoArcConstruction.Space := h69
    exact («conditional_rule.sum-not-path-connected» (X := X) (Y := Y) : ((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) → False))
  have h67 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := propLogic9 (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) h70
  exact h67
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
  have h72 : (TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) → (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
    clear * -
    let X : Type _ := (TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
    intro h1
    let : TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))
  have h71 : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := propLogic10 (TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) h72 (fact41 branchAxiom1)
  exact h71
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h75 : (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h74 : ¬(LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic11 (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h75 (fact19 branchAxiom1) (fact38 branchAxiom1)
  exact h74
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
  have h76 : ((LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-locally-connected» (X := X) (Y := Y) : (LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space))
  have h73 : ¬(LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := propLogic8 (LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) h76 (fact43 branchAxiom1)
  exact h73
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h79 : (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h78 : ¬(LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic7 (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h79 (fact43 branchAxiom1)
  exact h78
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
  have h80 : ((LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (LocallyPathConnectedSpace TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-locally-path-connected» (X := X) (Y := Y) : (LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (LocallyPathConnectedSpace TopologyByExample.PseudoArcConstruction.Space))
  have h77 : ¬(LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := propLogic8 (LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (LocallyPathConnectedSpace TopologyByExample.PseudoArcConstruction.Space) h80 (fact45 branchAxiom1)
  exact h77
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h85 : (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.fully-t4-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h84 : ¬(TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic7 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h85 (fact37 branchAxiom1)
  exact h84
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h86 : (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-fully-t4» (X := X) : TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h83 : ¬(DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic10 (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h86 (fact47 branchAxiom1)
  exact h83
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h87 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h82 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic12 (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h87 (fact0 branchAxiom1) (fact48 branchAxiom1)
  exact h82
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
  have h88 : ((TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-locally-arc-connected» (X := X) (Y := Y) : (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PseudoArcConstruction.Space))
  have h81 : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := propLogic8 (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PseudoArcConstruction.Space) h88 (fact49 branchAxiom1)
  exact h81
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
  have h90 : (TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) → (PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
    clear * -
    let X : Type _ := (TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
    intro h1
    let : TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := h1
    exact («conditional_rule.biconnected-implies-connected» (X := X) : PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))
  have h89 : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := propLogic10 (TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) h90 (fact40 branchAxiom1)
  exact h89
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
  have h92 : (TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) → (TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
    clear * -
    let X : Type _ := (TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
    intro h1
    let : TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))
  have h91 : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := propLogic7 (TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) h92 (fact51 branchAxiom1)
  exact h91
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
  have h94 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  have h95 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  have h96 : (((TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) → False)) := by
    clear * - h94 h95
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    let : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := h94
    let : Nonempty TopologyByExample.PseudoArcConstruction.Space := h95
    exact («conditional_rule.sum-not-strongly-connected» (X := X) (Y := Y) : ((TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) → False))
  have h93 : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := propLogic9 (TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) h96
  exact h93
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h100 : (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h99 : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic20 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h100 (fact0 branchAxiom1) (fact7 branchAxiom1)
  exact h99
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h101 : (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h98 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic0 (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h101 (fact54 branchAxiom1)
  exact h98
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := by
  have h102 : ((TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-totally-path-disconnected» (X := X) (Y := Y) : (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space))
  have h97 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := propLogic3 (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) h102 (fact55 branchAxiom1) (fact2 branchAxiom1)
  exact h97
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) := by
  have h106 : (DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) → (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1
    let : DiscreteTopology TopologyByExample.PseudoArcConstruction.Space := h1
    exact («conditional_rule.discrete-implies-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
  have h105 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) := propLogic10 (DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) h106 (fact58 branchAxiom1)
  exact h105
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := by
  have h107 : (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) → (TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) → (DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := h1
    let : TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.PseudoArcConstruction.Space)
  have h104 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := propLogic17 (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) (DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) (TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) h107 (fact57 branchAxiom1) (fact59 branchAxiom1)
  exact h104
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
  have h108 : ((TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-totally-disconnected» (X := X) (Y := Y) : (TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space))
  have h103 : ¬(TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := propLogic15 (TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) h108 (fact60 branchAxiom1)
  exact h103
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) := by
  have h111 : (TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) → (TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1
    let : TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space)
  have h110 : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) := propLogic7 (TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) (TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) h111 (fact60 branchAxiom1)
  exact h110
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
  have h112 : ((TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space))
  have h109 : ¬(TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := propLogic15 (TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) h112 (fact62 branchAxiom1)
  exact h109
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := by
  have h117 : (LocallyPathConnectedSpace TopologyByExample.PseudoArcConstruction.Space) → (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1
    let : LocallyPathConnectedSpace TopologyByExample.PseudoArcConstruction.Space := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
  have h116 : ¬(LocallyPathConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := propLogic7 (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) (LocallyPathConnectedSpace TopologyByExample.PseudoArcConstruction.Space) h117 (fact58 branchAxiom1)
  exact h116
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology TopologyByExample.PseudoArcConstruction.Space) := by
  have h118 : (IndiscreteTopology TopologyByExample.PseudoArcConstruction.Space) → (LocallyPathConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1
    let : IndiscreteTopology TopologyByExample.PseudoArcConstruction.Space := h1
    exact («conditional_rule.indiscrete-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
  have h115 : ¬(IndiscreteTopology TopologyByExample.PseudoArcConstruction.Space) := propLogic10 (IndiscreteTopology TopologyByExample.PseudoArcConstruction.Space) (LocallyPathConnectedSpace TopologyByExample.PseudoArcConstruction.Space) h118 (fact64 branchAxiom1)
  exact h115
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) := by
  have h119 : (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) → (ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) → (IndiscreteTopology TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := h1
    let : ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space := h2
    exact («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := X) : IndiscreteTopology TopologyByExample.PseudoArcConstruction.Space)
  have h114 : ¬(ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) := propLogic17 (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) (IndiscreteTopology TopologyByExample.PseudoArcConstruction.Space) (ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) h119 (fact57 branchAxiom1) (fact65 branchAxiom1)
  exact h114
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
  have h120 : ((ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-zero-dimensional» (X := X) (Y := Y) : (ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space))
  have h113 : ¬(ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := propLogic15 (ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) h120 (fact66 branchAxiom1)
  exact h113
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) := by
  have h123 : (TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) → (T1Space TopologyByExample.PseudoArcConstruction.Space) → (TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space := h1
    let : T1Space TopologyByExample.PseudoArcConstruction.Space := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space)
  have h122 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) := propLogic63 (TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) (T1Space TopologyByExample.PseudoArcConstruction.Space) (TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) h123 (fact3 branchAxiom1) (fact60 branchAxiom1)
  exact h122
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
  have h124 : ((TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-scattered» (X := X) (Y := Y) : (TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space))
  have h121 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := propLogic15 (TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) h124 (fact68 branchAxiom1)
  exact h121
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
  have h126 : ((DiscreteTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (DiscreteTopology TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (DiscreteTopology TopologyByExample.PseudoArcConstruction.Space))
  have h125 : ¬(DiscreteTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := propLogic8 (DiscreteTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) h126 (fact48 branchAxiom1)
  exact h125
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h129 : (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h128 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic10 (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h129 (fact38 branchAxiom1)
  exact h128
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
  have h130 : ((TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space))
  have h127 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := propLogic8 (TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space) h130 (fact71 branchAxiom1)
  exact h127
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h133 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h132 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic10 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h133 (fact71 branchAxiom1)
  exact h132
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
  have h134 : ((TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-completely-metrizable» (X := X) (Y := Y) : (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space))
  have h131 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := propLogic8 (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space) h134 (fact73 branchAxiom1)
  exact h131
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := by
  have h136 : ((TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.CountablyMetacompactSpace TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := TopologyByExample.PseudoArcConstruction.Space
    exact («conditional_rule.sum-countably-metacompact» (X := X) (Y := Y) : (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ↔ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.CountablyMetacompactSpace TopologyByExample.PseudoArcConstruction.Space))
  have h135 : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := propLogic8 (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.CountablyMetacompactSpace TopologyByExample.PseudoArcConstruction.Space) h136 (fact36 branchAxiom1)
  exact h135
end conditionalProof8
open conditionalProof8 in
theorem conditionalWitness8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) :=
  ⟨(fact5 branchAxiom1), (fact8 branchAxiom1), (fact11 branchAxiom1), (fact18 branchAxiom1), (fact22 branchAxiom1), (fact24 branchAxiom1), (fact28 branchAxiom1), (fact32 branchAxiom1), (fact35 branchAxiom1), (fact39 branchAxiom1), (fact40 branchAxiom1), (fact41 branchAxiom1), (fact42 branchAxiom1), (fact44 branchAxiom1), (fact46 branchAxiom1), (fact50 branchAxiom1), (fact51 branchAxiom1), (fact52 branchAxiom1), (fact53 branchAxiom1), (fact56 branchAxiom1), (fact61 branchAxiom1), (fact63 branchAxiom1), (fact67 branchAxiom1), (fact69 branchAxiom1), (fact70 branchAxiom1), (fact72 branchAxiom1), (fact74 branchAxiom1), (fact75 branchAxiom1)⟩

namespace conditionalProof20
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : IndiscreteTopology (WithTopology Bool ⊤) := by
  have h4 : IndiscreteTopology (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
  exact h4
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(Subsingleton (WithTopology Bool ⊤)) := by
  have h6 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h6
  have h5 : ¬(Subsingleton (WithTopology Bool ⊤)) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h6
    exact (not_subsingleton X))
  exact h5
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T0Space (WithTopology Bool ⊤)) := by
  have h7 : (IndiscreteTopology (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) → (Subsingleton (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    let : T0Space (WithTopology Bool ⊤) := h2
    exact («conditional_rule.indiscrete-t0-implies-subsingleton» (X := X) : Subsingleton (WithTopology Bool ⊤))
  have h3 : ¬(T0Space (WithTopology Bool ⊤)) := propLogic17 (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) h7 (fact0 branchAxiom1) (fact1 branchAxiom1)
  exact h3
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T0Space (ℕ × WithTopology Bool ⊤)) := by
  have h9 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h9
  have h8 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h9
    exact (inferInstance))
  have h11 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h11
  have h10 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h11
    exact (inferInstance))
  have h12 : ((T0Space (ℕ × WithTopology Bool ⊤)) ↔ (T0Space ℕ) ∧ (T0Space (WithTopology Bool ⊤))) := by
    clear * - h8 h10
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℕ := h8
    let : Nonempty (WithTopology Bool ⊤) := h10
    exact («conditional_rule.product-t0» (X := X) (Y := Y) : (T0Space (ℕ × WithTopology Bool ⊤)) ↔ (T0Space ℕ) ∧ (T0Space (WithTopology Bool ⊤)))
  have h2 : ¬(T0Space (ℕ × WithTopology Bool ⊤)) := propLogic59 (T0Space (WithTopology Bool ⊤)) (T0Space ℕ) (T0Space (ℕ × WithTopology Bool ⊤)) h12 (fact2 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T0Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h13 : ((T0Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (T0Space (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (T0Space (ℕ × WithTopology Bool ⊤)))
  have h1 : ¬(T0Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic15 (T0Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T0Space (ℕ × WithTopology Bool ⊤)) h13 (fact3 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T1Space (WithTopology Bool ⊤)) := by
  have h17 : (T1Space (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : T1Space (WithTopology Bool ⊤) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (WithTopology Bool ⊤))
  have h16 : ¬(T1Space (WithTopology Bool ⊤)) := propLogic7 (T0Space (WithTopology Bool ⊤)) (T1Space (WithTopology Bool ⊤)) h17 (fact2 branchAxiom1)
  exact h16
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T1Space (ℕ × WithTopology Bool ⊤)) := by
  have h19 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h19
  have h18 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h19
    exact (inferInstance))
  have h21 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h21
  have h20 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h21
    exact (inferInstance))
  have h22 : ((T1Space (ℕ × WithTopology Bool ⊤)) ↔ (T1Space ℕ) ∧ (T1Space (WithTopology Bool ⊤))) := by
    clear * - h18 h20
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℕ := h18
    let : Nonempty (WithTopology Bool ⊤) := h20
    exact («conditional_rule.product-t1» (X := X) (Y := Y) : (T1Space (ℕ × WithTopology Bool ⊤)) ↔ (T1Space ℕ) ∧ (T1Space (WithTopology Bool ⊤)))
  have h15 : ¬(T1Space (ℕ × WithTopology Bool ⊤)) := propLogic59 (T1Space (WithTopology Bool ⊤)) (T1Space ℕ) (T1Space (ℕ × WithTopology Bool ⊤)) h22 (fact5 branchAxiom1)
  exact h15
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T1Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h23 : ((T1Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (T1Space (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (T1Space (ℕ × WithTopology Bool ⊤)))
  have h14 : ¬(T1Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic15 (T1Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (ℕ × WithTopology Bool ⊤)) h23 (fact6 branchAxiom1)
  exact h14
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) := by
  have h28 : (IndiscreteTopology (WithTopology Bool ⊤)) → (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤))
  have h27 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) := propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) h28 (fact0 branchAxiom1)
  exact h27
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : Countable (WithTopology Bool ⊤) := inferInstance
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) := by
  have h30 : (Countable (WithTopology Bool ⊤)) → (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) → (Subsingleton (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : Countable (WithTopology Bool ⊤) := h1
    let : TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.countable-arc-connected-implies-subsingleton» (X := X) : Subsingleton (WithTopology Bool ⊤))
  have h29 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) := propLogic16 (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) (Countable (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) h30 (fact9 branchAxiom1) (fact1 branchAxiom1)
  exact h29
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T2Space (WithTopology Bool ⊤)) := by
  have h31 : (T2Space (WithTopology Bool ⊤)) → (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) → (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : T2Space (WithTopology Bool ⊤) := h1
    let : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤))
  have h26 : ¬(T2Space (WithTopology Bool ⊤)) := propLogic35 (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) (T2Space (WithTopology Bool ⊤)) h31 (fact8 branchAxiom1) (fact10 branchAxiom1)
  exact h26
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T2Space (ℕ × WithTopology Bool ⊤)) := by
  have h33 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h33
  have h32 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h33
    exact (inferInstance))
  have h35 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h35
  have h34 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h35
    exact (inferInstance))
  have h36 : ((T2Space (ℕ × WithTopology Bool ⊤)) ↔ (T2Space ℕ) ∧ (T2Space (WithTopology Bool ⊤))) := by
    clear * - h32 h34
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℕ := h32
    let : Nonempty (WithTopology Bool ⊤) := h34
    exact («conditional_rule.product-t2» (X := X) (Y := Y) : (T2Space (ℕ × WithTopology Bool ⊤)) ↔ (T2Space ℕ) ∧ (T2Space (WithTopology Bool ⊤)))
  have h25 : ¬(T2Space (ℕ × WithTopology Bool ⊤)) := propLogic59 (T2Space (WithTopology Bool ⊤)) (T2Space ℕ) (T2Space (ℕ × WithTopology Bool ⊤)) h36 (fact11 branchAxiom1)
  exact h25
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T2Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h37 : ((T2Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (T2Space (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (T2Space (ℕ × WithTopology Bool ⊤)))
  have h24 : ¬(T2Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic15 (T2Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T2Space (ℕ × WithTopology Bool ⊤)) h37 (fact12 branchAxiom1)
  exact h24
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T25Space (WithTopology Bool ⊤)) := by
  have h41 : (T25Space (WithTopology Bool ⊤)) → (T2Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : T25Space (WithTopology Bool ⊤) := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space (WithTopology Bool ⊤))
  have h40 : ¬(T25Space (WithTopology Bool ⊤)) := propLogic7 (T2Space (WithTopology Bool ⊤)) (T25Space (WithTopology Bool ⊤)) h41 (fact11 branchAxiom1)
  exact h40
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T25Space (ℕ × WithTopology Bool ⊤)) := by
  have h43 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h43
  have h42 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h43
    exact (inferInstance))
  have h45 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h45
  have h44 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h45
    exact (inferInstance))
  have h46 : ((T25Space (ℕ × WithTopology Bool ⊤)) ↔ (T25Space ℕ) ∧ (T25Space (WithTopology Bool ⊤))) := by
    clear * - h42 h44
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℕ := h42
    let : Nonempty (WithTopology Bool ⊤) := h44
    exact («conditional_rule.product-urysohn» (X := X) (Y := Y) : (T25Space (ℕ × WithTopology Bool ⊤)) ↔ (T25Space ℕ) ∧ (T25Space (WithTopology Bool ⊤)))
  have h39 : ¬(T25Space (ℕ × WithTopology Bool ⊤)) := propLogic59 (T25Space (WithTopology Bool ⊤)) (T25Space ℕ) (T25Space (ℕ × WithTopology Bool ⊤)) h46 (fact14 branchAxiom1)
  exact h39
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T25Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h47 : ((T25Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (T25Space (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-urysohn» (X := X) (Y := Y) : (T25Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (T25Space (ℕ × WithTopology Bool ⊤)))
  have h38 : ¬(T25Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic15 (T25Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T25Space (ℕ × WithTopology Bool ⊤)) h47 (fact15 branchAxiom1)
  exact h38
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreirreducibleSpace (WithTopology Bool ⊤) := by
  have h53 : (IndiscreteTopology (WithTopology Bool ⊤)) → (PreirreducibleSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-hyperconnected» (X := X) : PreirreducibleSpace (WithTopology Bool ⊤))
  have h52 : PreirreducibleSpace (WithTopology Bool ⊤) := propLogic1 (PreirreducibleSpace (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) h53 (fact0 branchAxiom1)
  exact h52
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) := by
  have h54 : (PreirreducibleSpace (WithTopology Bool ⊤)) → (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : PreirreducibleSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤))
  have h51 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) := propLogic0 (PreirreducibleSpace (WithTopology Bool ⊤)) (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) h54 (fact17 branchAxiom1)
  exact h51
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) := by
  have h55 : (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) → (TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) → (Subsingleton (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton (WithTopology Bool ⊤))
  have h50 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) := propLogic16 (TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) h55 (fact18 branchAxiom1) (fact1 branchAxiom1)
  exact h50
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)) := by
  have h57 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h57
  have h56 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h57
    exact (inferInstance))
  have h59 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h59
  have h58 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h59
    exact (inferInstance))
  have h60 : ((TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)) ↔ (TopologyByExample.FunctionallyHausdorffSpace ℕ) ∧ (TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤))) := by
    clear * - h56 h58
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℕ := h56
    let : Nonempty (WithTopology Bool ⊤) := h58
    exact («conditional_rule.product-functionally-hausdorff» (X := X) (Y := Y) : (TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)) ↔ (TopologyByExample.FunctionallyHausdorffSpace ℕ) ∧ (TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)))
  have h49 : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)) := propLogic59 (TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) (TopologyByExample.FunctionallyHausdorffSpace ℕ) (TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)) h60 (fact19 branchAxiom1)
  exact h49
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h61 : ((TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-functionally-hausdorff» (X := X) (Y := Y) : (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)))
  have h48 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic15 (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)) h61 (fact20 branchAxiom1)
  exact h48
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by exact TopologyByExample.GoodManifold.normalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T2Space (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h67 : (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : T2Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h66 : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h67 (fact23 branchAxiom1)
  exact h66
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h68 : (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.t1-implies-r0» (X := X) : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h65 : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h68 (fact24 branchAxiom1)
  exact h65
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h69 : (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.normal-r0-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h64 : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic4 (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h69 (fact22 branchAxiom1) (fact25 branchAxiom1)
  exact h64
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h70 : (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h63 : RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h70 (fact26 branchAxiom1)
  exact h63
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : DiscreteTopology ℕ := by
  have h74 : DiscreteTopology ℕ := (by
    let X := ℕ
    exact (inferInstance))
  exact h74
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologicalSpace.MetrizableSpace ℕ := by
  have h75 : (DiscreteTopology ℕ) → (TopologicalSpace.MetrizableSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : DiscreteTopology ℕ := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace ℕ)
  have h73 : TopologicalSpace.MetrizableSpace ℕ := propLogic0 (DiscreteTopology ℕ) (TopologicalSpace.MetrizableSpace ℕ) h75 (fact28 branchAxiom1)
  exact h73
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace ℕ := by
  have h76 : (TopologicalSpace.MetrizableSpace ℕ) → (RegularSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℕ := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace ℕ)
  have h72 : RegularSpace ℕ := propLogic0 (TopologicalSpace.MetrizableSpace ℕ) (RegularSpace ℕ) h76 (fact29 branchAxiom1)
  exact h72
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ZeroDimensionalSpace (WithTopology Bool ⊤) := by
  have h80 : (IndiscreteTopology (WithTopology Bool ⊤)) → (ZeroDimensionalSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace (WithTopology Bool ⊤))
  have h79 : ZeroDimensionalSpace (WithTopology Bool ⊤) := propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) h80 (fact0 branchAxiom1)
  exact h79
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace (WithTopology Bool ⊤) := by
  have h81 : (ZeroDimensionalSpace (WithTopology Bool ⊤)) → (CompletelyRegularSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : ZeroDimensionalSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace (WithTopology Bool ⊤))
  have h78 : CompletelyRegularSpace (WithTopology Bool ⊤) := propLogic1 (CompletelyRegularSpace (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) h81 (fact31 branchAxiom1)
  exact h78
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace (WithTopology Bool ⊤) := by
  have h82 : (CompletelyRegularSpace (WithTopology Bool ⊤)) → (RegularSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : CompletelyRegularSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (WithTopology Bool ⊤))
  have h77 : RegularSpace (WithTopology Bool ⊤) := propLogic0 (CompletelyRegularSpace (WithTopology Bool ⊤)) (RegularSpace (WithTopology Bool ⊤)) h82 (fact32 branchAxiom1)
  exact h77
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace (ℕ × WithTopology Bool ⊤) := by
  have h83 : (RegularSpace ℕ) → (RegularSpace (WithTopology Bool ⊤)) → (RegularSpace (ℕ × WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : RegularSpace ℕ := h1
    let : RegularSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.product-regular.forward» (X := X) (Y := Y) : RegularSpace (ℕ × WithTopology Bool ⊤))
  have h71 : RegularSpace (ℕ × WithTopology Bool ⊤) := propLogic5 (RegularSpace (WithTopology Bool ⊤)) (RegularSpace ℕ) (RegularSpace (ℕ × WithTopology Bool ⊤)) h83 (fact30 branchAxiom1) (fact33 branchAxiom1)
  exact h71
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := by
  have h84 : ((RegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (RegularSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-regular» (X := X) (Y := Y) : (RegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (RegularSpace (ℕ × WithTopology Bool ⊤)))
  have h62 : RegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := propLogic3 (RegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (RegularSpace (ℕ × WithTopology Bool ⊤)) h84 (fact27 branchAxiom1) (fact34 branchAxiom1)
  exact h62
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ZeroDimensionalSpace ℕ := by
  have h89 : (DiscreteTopology ℕ) → (ZeroDimensionalSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : DiscreteTopology ℕ := h1
    exact («conditional_rule.discrete-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace ℕ)
  have h88 : ZeroDimensionalSpace ℕ := propLogic0 (DiscreteTopology ℕ) (ZeroDimensionalSpace ℕ) h89 (fact28 branchAxiom1)
  exact h88
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace ℕ := by
  have h90 : (ZeroDimensionalSpace ℕ) → (CompletelyRegularSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : ZeroDimensionalSpace ℕ := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace ℕ)
  have h87 : CompletelyRegularSpace ℕ := propLogic1 (CompletelyRegularSpace ℕ) (ZeroDimensionalSpace ℕ) h90 (fact36 branchAxiom1)
  exact h87
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace (ℕ × WithTopology Bool ⊤) := by
  have h91 : (CompletelyRegularSpace ℕ) → (CompletelyRegularSpace (WithTopology Bool ⊤)) → (CompletelyRegularSpace (ℕ × WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : CompletelyRegularSpace ℕ := h1
    let : CompletelyRegularSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.product-completely-regular.forward» (X := X) (Y := Y) : CompletelyRegularSpace (ℕ × WithTopology Bool ⊤))
  have h86 : CompletelyRegularSpace (ℕ × WithTopology Bool ⊤) := propLogic5 (CompletelyRegularSpace (WithTopology Bool ⊤)) (CompletelyRegularSpace ℕ) (CompletelyRegularSpace (ℕ × WithTopology Bool ⊤)) h91 (fact37 branchAxiom1) (fact32 branchAxiom1)
  exact h86
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := by
  have h92 : ((CompletelyRegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (CompletelyRegularSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (CompletelyRegularSpace (ℕ × WithTopology Bool ⊤)))
  have h85 : CompletelyRegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := propLogic3 (CompletelyRegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (CompletelyRegularSpace (ℕ × WithTopology Bool ⊤)) h92 (fact26 branchAxiom1) (fact38 branchAxiom1)
  exact h85
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) := by
  have h97 : (IndiscreteTopology (WithTopology Bool ⊤)) → (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤))
  have h96 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) := propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) h97 (fact0 branchAxiom1)
  exact h96
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (WithTopology Bool ⊤) := by
  have h98 : (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) → (NormalSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.ultraconnected-implies-normal» (X := X) : NormalSpace (WithTopology Bool ⊤))
  have h95 : NormalSpace (WithTopology Bool ⊤) := propLogic1 (NormalSpace (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) h98 (fact40 branchAxiom1)
  exact h95
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (ℕ × WithTopology Bool ⊤) := by
  have h100 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h100
  have h99 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h100
    exact (inferInstance))
  have h101 : (((DiscreteTopology ℕ) → (NormalSpace (WithTopology Bool ⊤)) → (NormalSpace (ℕ × WithTopology Bool ⊤))) ∧ ((DiscreteTopology ℕ) → (NormalSpace (ℕ × WithTopology Bool ⊤)) → (NormalSpace (WithTopology Bool ⊤)))) := by
    clear * - h99
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℕ := h99
    exact («conditional_rule.product-with-discrete-first-factor-normal» (X := X) (Y := Y) : ((DiscreteTopology ℕ) → (NormalSpace (WithTopology Bool ⊤)) → (NormalSpace (ℕ × WithTopology Bool ⊤))) ∧ ((DiscreteTopology ℕ) → (NormalSpace (ℕ × WithTopology Bool ⊤)) → (NormalSpace (WithTopology Bool ⊤))))
  have h94 : NormalSpace (ℕ × WithTopology Bool ⊤) := propLogic40 (DiscreteTopology ℕ) (NormalSpace (WithTopology Bool ⊤)) (NormalSpace (ℕ × WithTopology Bool ⊤)) h101 (fact28 branchAxiom1) (fact41 branchAxiom1)
  exact h94
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := by
  have h102 : ((NormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (NormalSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-normal» (X := X) (Y := Y) : (NormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (NormalSpace (ℕ × WithTopology Bool ⊤)))
  have h93 : NormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := propLogic3 (NormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (NormalSpace (ℕ × WithTopology Bool ⊤)) h102 (fact22 branchAxiom1) (fact42 branchAxiom1)
  exact h93
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by exact TopologyByExample.GoodManifold.not_completelyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h104 : ((CompletelyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (CompletelyNormalSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-completely-normal» (X := X) (Y := Y) : (CompletelyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (CompletelyNormalSpace (ℕ × WithTopology Bool ⊤)))
  have h103 : ¬(CompletelyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic8 (CompletelyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (CompletelyNormalSpace (ℕ × WithTopology Bool ⊤)) h104 (fact44 branchAxiom1)
  exact h103
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h107 : (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h106 : ¬(PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic7 (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h107 (fact44 branchAxiom1)
  exact h106
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h108 : ((PerfectlyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (PerfectlyNormalSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-perfectly-normal» (X := X) (Y := Y) : (PerfectlyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (PerfectlyNormalSpace (ℕ × WithTopology Bool ⊤)))
  have h105 : ¬(PerfectlyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic8 (PerfectlyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (ℕ × WithTopology Bool ⊤)) h108 (fact46 branchAxiom1)
  exact h105
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h110 : Nonempty (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
  have h113 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h113
  have h112 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h113
    exact (inferInstance))
  let : Nonempty ℕ := h112
  have h115 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h115
  have h114 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h115
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h114
  have h111 : Nonempty (ℕ × WithTopology Bool ⊤) := inferInstance
  have h116 : (((PreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → False)) := by
    clear * - h110 h111
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    let : Nonempty (TopologyByExample.GoodManifold.Space branchAxiom1) := h110
    let : Nonempty (ℕ × WithTopology Bool ⊤) := h111
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → False))
  have h109 : ¬(PreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic9 (PreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) h116
  exact h109
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h118 : Nonempty (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
  have h121 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h121
  have h120 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h121
    exact (inferInstance))
  let : Nonempty ℕ := h120
  have h123 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h123
  have h122 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h123
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h122
  have h119 : Nonempty (ℕ × WithTopology Bool ⊤) := inferInstance
  have h124 : (((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → False)) := by
    clear * - h118 h119
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    let : Nonempty (TopologyByExample.GoodManifold.Space branchAxiom1) := h118
    let : Nonempty (ℕ × WithTopology Bool ⊤) := h119
    exact («conditional_rule.sum-not-path-connected» (X := X) (Y := Y) : ((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → False))
  have h117 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic9 (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) h124
  exact h117
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h126 : (TopologyByExample.ArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := (TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)
    intro h1
    let : TopologyByExample.ArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))
  have h125 : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic10 (TopologyByExample.ArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) h126 (fact49 branchAxiom1)
  exact h125
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h130 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h129 : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h130 (fact51 branchAxiom1)
  exact h129
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h131 : (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h128 : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h131 (fact52 branchAxiom1)
  exact h128
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace ℕ := by
  have h134 : (DiscreteTopology ℕ) → (LocallyConnectedSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : DiscreteTopology ℕ := h1
    exact («conditional_rule.discrete-implies-locally-connected» (X := X) : LocallyConnectedSpace ℕ)
  have h133 : LocallyConnectedSpace ℕ := propLogic0 (DiscreteTopology ℕ) (LocallyConnectedSpace ℕ) h134 (fact28 branchAxiom1)
  exact h133
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace (WithTopology Bool ⊤) := by
  have h137 : (IndiscreteTopology (WithTopology Bool ⊤)) → (LocallyPathConnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (WithTopology Bool ⊤))
  have h136 : LocallyPathConnectedSpace (WithTopology Bool ⊤) := propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (LocallyPathConnectedSpace (WithTopology Bool ⊤)) h137 (fact0 branchAxiom1)
  exact h136
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (WithTopology Bool ⊤) := by
  have h138 : (LocallyPathConnectedSpace (WithTopology Bool ⊤)) → (LocallyConnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : LocallyPathConnectedSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (WithTopology Bool ⊤))
  have h135 : LocallyConnectedSpace (WithTopology Bool ⊤) := propLogic1 (LocallyConnectedSpace (WithTopology Bool ⊤)) (LocallyPathConnectedSpace (WithTopology Bool ⊤)) h138 (fact55 branchAxiom1)
  exact h135
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (ℕ × WithTopology Bool ⊤) := by
  have h139 : (LocallyConnectedSpace ℕ) → (LocallyConnectedSpace (WithTopology Bool ⊤)) → (LocallyConnectedSpace (ℕ × WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : LocallyConnectedSpace ℕ := h1
    let : LocallyConnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.product-locally-connected.forward» (X := X) (Y := Y) : LocallyConnectedSpace (ℕ × WithTopology Bool ⊤))
  have h132 : LocallyConnectedSpace (ℕ × WithTopology Bool ⊤) := propLogic5 (LocallyConnectedSpace (WithTopology Bool ⊤)) (LocallyConnectedSpace ℕ) (LocallyConnectedSpace (ℕ × WithTopology Bool ⊤)) h139 (fact54 branchAxiom1) (fact56 branchAxiom1)
  exact h132
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := by
  have h140 : ((LocallyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (LocallyConnectedSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-locally-connected» (X := X) (Y := Y) : (LocallyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (LocallyConnectedSpace (ℕ × WithTopology Bool ⊤)))
  have h127 : LocallyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := propLogic3 (LocallyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyConnectedSpace (ℕ × WithTopology Bool ⊤)) h140 (fact53 branchAxiom1) (fact57 branchAxiom1)
  exact h127
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocallyArcConnectedSpace ℕ := by
  have h145 : (DiscreteTopology ℕ) → (TopologyByExample.LocallyArcConnectedSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : DiscreteTopology ℕ := h1
    exact («conditional_rule.discrete-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace ℕ)
  have h144 : TopologyByExample.LocallyArcConnectedSpace ℕ := propLogic0 (DiscreteTopology ℕ) (TopologyByExample.LocallyArcConnectedSpace ℕ) h145 (fact28 branchAxiom1)
  exact h144
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace ℕ := by
  have h146 : (TopologyByExample.LocallyArcConnectedSpace ℕ) → (LocallyPathConnectedSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace ℕ := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace ℕ)
  have h143 : LocallyPathConnectedSpace ℕ := propLogic0 (TopologyByExample.LocallyArcConnectedSpace ℕ) (LocallyPathConnectedSpace ℕ) h146 (fact59 branchAxiom1)
  exact h143
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace (ℕ × WithTopology Bool ⊤) := by
  have h147 : (LocallyPathConnectedSpace ℕ) → (LocallyPathConnectedSpace (WithTopology Bool ⊤)) → (LocallyPathConnectedSpace (ℕ × WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : LocallyPathConnectedSpace ℕ := h1
    let : LocallyPathConnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.product-locally-path-connected.forward» (X := X) (Y := Y) : LocallyPathConnectedSpace (ℕ × WithTopology Bool ⊤))
  have h142 : LocallyPathConnectedSpace (ℕ × WithTopology Bool ⊤) := propLogic5 (LocallyPathConnectedSpace (WithTopology Bool ⊤)) (LocallyPathConnectedSpace ℕ) (LocallyPathConnectedSpace (ℕ × WithTopology Bool ⊤)) h147 (fact60 branchAxiom1) (fact55 branchAxiom1)
  exact h142
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := by
  have h148 : ((LocallyPathConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (LocallyPathConnectedSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-locally-path-connected» (X := X) (Y := Y) : (LocallyPathConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (LocallyPathConnectedSpace (ℕ × WithTopology Bool ⊤)))
  have h141 : LocallyPathConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := propLogic3 (LocallyPathConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (ℕ × WithTopology Bool ⊤)) h148 (fact52 branchAxiom1) (fact61 branchAxiom1)
  exact h141
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : Countable (ℕ × WithTopology Bool ⊤) := inferInstance
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : Cardinal.mk (ℕ × WithTopology Bool ⊤) < Cardinal.continuum := by
  have h152 : (Countable (ℕ × WithTopology Bool ⊤)) → (Cardinal.mk (ℕ × WithTopology Bool ⊤) < Cardinal.continuum) := by
    clear * -
    let X : Type _ := ℕ × WithTopology Bool ⊤
    intro h1
    let : Countable (ℕ × WithTopology Bool ⊤) := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk (ℕ × WithTopology Bool ⊤) < Cardinal.continuum)
  have h151 : Cardinal.mk (ℕ × WithTopology Bool ⊤) < Cardinal.continuum := propLogic1 (Cardinal.mk (ℕ × WithTopology Bool ⊤) < Cardinal.continuum) (Countable (ℕ × WithTopology Bool ⊤)) h152 (fact63 branchAxiom1)
  exact h151
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology (WithTopology Bool ⊤)) := by
  have h155 : (DiscreteTopology (WithTopology Bool ⊤)) → (IndiscreteTopology (WithTopology Bool ⊤)) → (Subsingleton (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : DiscreteTopology (WithTopology Bool ⊤) := h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h2
    exact («conditional_rule.discrete-indiscrete-implies-subsingleton» (X := X) : Subsingleton (WithTopology Bool ⊤))
  have h154 : ¬(DiscreteTopology (WithTopology Bool ⊤)) := propLogic63 (DiscreteTopology (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) h155 (fact0 branchAxiom1) (fact1 branchAxiom1)
  exact h154
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology (ℕ × WithTopology Bool ⊤)) := by
  have h157 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h157
  have h156 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h157
    exact (inferInstance))
  have h158 : (((DiscreteTopology (ℕ × WithTopology Bool ⊤)) → (DiscreteTopology (WithTopology Bool ⊤)))) := by
    clear * - h156
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℕ := h156
    exact («conditional_rule.product-discrete-second-factor» (X := X) (Y := Y) : ((DiscreteTopology (ℕ × WithTopology Bool ⊤)) → (DiscreteTopology (WithTopology Bool ⊤))))
  have h153 : ¬(DiscreteTopology (ℕ × WithTopology Bool ⊤)) := propLogic88 (DiscreteTopology (WithTopology Bool ⊤)) (DiscreteTopology (ℕ × WithTopology Bool ⊤)) h158 (fact65 branchAxiom1)
  exact h153
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤)) := by
  have h159 : (TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤)) → (Cardinal.mk (ℕ × WithTopology Bool ⊤) < Cardinal.continuum) → (DiscreteTopology (ℕ × WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := ℕ × WithTopology Bool ⊤
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤) := h1
    exact («conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (ℕ × WithTopology Bool ⊤))
  have h150 : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤)) := propLogic13 (Cardinal.mk (ℕ × WithTopology Bool ⊤) < Cardinal.continuum) (DiscreteTopology (ℕ × WithTopology Bool ⊤)) (TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤)) h159 (fact64 branchAxiom1) (fact66 branchAxiom1)
  exact h150
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h160 : ((TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-locally-arc-connected» (X := X) (Y := Y) : (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤)))
  have h149 : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic15 (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤)) h160 (fact67 branchAxiom1)
  exact h149
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h162 : (TopologyByExample.BiconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → (PreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := (TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)
    intro h1
    let : TopologyByExample.BiconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := h1
    exact («conditional_rule.biconnected-implies-connected» (X := X) : PreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))
  have h161 : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic10 (TopologyByExample.BiconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (PreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) h162 (fact48 branchAxiom1)
  exact h161
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h164 : (TopologyByExample.HasDispersionPoint ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → (TopologyByExample.BiconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := (TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)
    intro h1
    let : TopologyByExample.HasDispersionPoint ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))
  have h163 : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic7 (TopologyByExample.BiconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.HasDispersionPoint ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) h164 (fact69 branchAxiom1)
  exact h163
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h166 : Nonempty (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
  have h169 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h169
  have h168 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h169
    exact (inferInstance))
  let : Nonempty ℕ := h168
  have h171 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h171
  have h170 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h171
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h170
  have h167 : Nonempty (ℕ × WithTopology Bool ⊤) := inferInstance
  have h172 : (((TopologyByExample.StronglyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → False)) := by
    clear * - h166 h167
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    let : Nonempty (TopologyByExample.GoodManifold.Space branchAxiom1) := h166
    let : Nonempty (ℕ × WithTopology Bool ⊤) := h167
    exact («conditional_rule.sum-not-strongly-connected» (X := X) (Y := Y) : ((TopologyByExample.StronglyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → False))
  have h165 : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic9 (TopologyByExample.StronglyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) h172
  exact h165
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h177 : (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h176 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h177 (fact46 branchAxiom1)
  exact h176
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h178 : (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h175 : ¬(DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h178 (fact72 branchAxiom1)
  exact h175
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h179 : (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h174 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic35 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h179 (fact52 branchAxiom1) (fact73 branchAxiom1)
  exact h174
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h180 : ((TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-totally-path-disconnected» (X := X) (Y := Y) : (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)))
  have h173 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic8 (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) h180 (fact74 branchAxiom1)
  exact h173
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h185 : (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h184 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h185 (fact76 branchAxiom1)
  exact h184
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h186 : (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h183 : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h186 (fact77 branchAxiom1)
  exact h183
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h187 : (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h182 : ¬(TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic17 (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h187 (fact78 branchAxiom1) (fact73 branchAxiom1)
  exact h182
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h188 : ((TotallyDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-totally-disconnected» (X := X) (Y := Y) : (TotallyDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤)))
  have h181 : ¬(TotallyDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic8 (TotallyDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤)) h188 (fact79 branchAxiom1)
  exact h181
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h191 : (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h190 : ¬(TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic7 (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h191 (fact79 branchAxiom1)
  exact h190
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallySeparatedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h192 : ((TotallySeparatedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TotallySeparatedSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TotallySeparatedSpace (ℕ × WithTopology Bool ⊤)))
  have h189 : ¬(TotallySeparatedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic8 (TotallySeparatedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallySeparatedSpace (ℕ × WithTopology Bool ⊤)) h192 (fact81 branchAxiom1)
  exact h189
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h195 : (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h194 : ¬(ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic17 (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h195 (fact53 branchAxiom1) (fact46 branchAxiom1)
  exact h194
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(ZeroDimensionalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h196 : ((ZeroDimensionalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-zero-dimensional» (X := X) (Y := Y) : (ZeroDimensionalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤)))
  have h193 : ¬(ZeroDimensionalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic8 (ZeroDimensionalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤)) h196 (fact83 branchAxiom1)
  exact h193
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h199 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h198 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic27 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h199 (fact51 branchAxiom1) (fact73 branchAxiom1)
  exact h198
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h200 : ((TopologyByExample.ScatteredSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-scattered» (X := X) (Y := Y) : (TopologyByExample.ScatteredSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤)))
  have h197 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic8 (TopologyByExample.ScatteredSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤)) h200 (fact85 branchAxiom1)
  exact h197
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h202 : ((DiscreteTopology ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (DiscreteTopology (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (DiscreteTopology (ℕ × WithTopology Bool ⊤)))
  have h201 : ¬(DiscreteTopology ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic8 (DiscreteTopology ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (DiscreteTopology (ℕ × WithTopology Bool ⊤)) h202 (fact73 branchAxiom1)
  exact h201
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h204 : ((TopologicalSpace.MetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace (ℕ × WithTopology Bool ⊤)))
  have h203 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic8 (TopologicalSpace.MetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (ℕ × WithTopology Bool ⊤)) h204 (fact72 branchAxiom1)
  exact h203
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h207 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h206 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h207 (fact72 branchAxiom1)
  exact h206
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h208 : ((TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-completely-metrizable» (X := X) (Y := Y) : (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × WithTopology Bool ⊤)))
  have h205 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic8 (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × WithTopology Bool ⊤)) h208 (fact89 branchAxiom1)
  exact h205
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by exact TopologyByExample.GoodManifold.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h210 : ((TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.CountablyMetacompactSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-countably-metacompact» (X := X) (Y := Y) : (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.CountablyMetacompactSpace (ℕ × WithTopology Bool ⊤)))
  have h209 : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic8 (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.CountablyMetacompactSpace (ℕ × WithTopology Bool ⊤)) h210 (fact91 branchAxiom1)
  exact h209
end conditionalProof20
open conditionalProof20 in
theorem conditionalWitness20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : (¬(T0Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(T1Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(T2Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(T25Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (RegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ∧ (CompletelyRegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ∧ (NormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (LocallyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ∧ (LocallyPathConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(DiscreteTopology ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) :=
  ⟨(fact4 branchAxiom1), (fact7 branchAxiom1), (fact13 branchAxiom1), (fact16 branchAxiom1), (fact21 branchAxiom1), (fact35 branchAxiom1), (fact39 branchAxiom1), (fact43 branchAxiom1), (fact45 branchAxiom1), (fact47 branchAxiom1), (fact48 branchAxiom1), (fact49 branchAxiom1), (fact50 branchAxiom1), (fact58 branchAxiom1), (fact62 branchAxiom1), (fact68 branchAxiom1), (fact69 branchAxiom1), (fact70 branchAxiom1), (fact71 branchAxiom1), (fact75 branchAxiom1), (fact80 branchAxiom1), (fact82 branchAxiom1), (fact84 branchAxiom1), (fact86 branchAxiom1), (fact87 branchAxiom1), (fact88 branchAxiom1), (fact90 branchAxiom1), (fact92 branchAxiom1)⟩

namespace conditionalProof29
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T2Space (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h4 : (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : T2Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h3 : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h4 (fact0 branchAxiom1)
  exact h3
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h5 : Nonempty (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
  have h6 : (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * - h5
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let : Nonempty (TopologyByExample.GoodManifold.Space branchAxiom1) := h5
    intro h1
    let : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.t1-nonempty-implies-has-closed-point» (X := X) : TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h2 : TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h6 (fact1 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T1Space TopologyByExample.ConeLexicographicSquare := by
  have h9 : (T2Space TopologyByExample.ConeLexicographicSquare) → (T1Space TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    let : T2Space TopologyByExample.ConeLexicographicSquare := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.ConeLexicographicSquare)
  have h8 : T1Space TopologyByExample.ConeLexicographicSquare := propLogic1 (T1Space TopologyByExample.ConeLexicographicSquare) (T2Space TopologyByExample.ConeLexicographicSquare) h9 (fact3 branchAxiom1)
  exact h8
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare := by
  have h10 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have h11 : (T1Space TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) := by
    clear * - h10
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    let : Nonempty TopologyByExample.ConeLexicographicSquare := h10
    intro h1
    let : T1Space TopologyByExample.ConeLexicographicSquare := h1
    exact («conditional_rule.t1-nonempty-implies-has-closed-point» (X := X) : TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare)
  have h7 : TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare := propLogic1 (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (T1Space TopologyByExample.ConeLexicographicSquare) h11 (fact4 branchAxiom1)
  exact h7
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h13 : (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h12 : T0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h13 (fact1 branchAxiom1)
  exact h12
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T0Space TopologyByExample.ConeLexicographicSquare := by
  have h15 : (T1Space TopologyByExample.ConeLexicographicSquare) → (T0Space TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    let : T1Space TopologyByExample.ConeLexicographicSquare := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.ConeLexicographicSquare)
  have h14 : T0Space TopologyByExample.ConeLexicographicSquare := propLogic1 (T0Space TopologyByExample.ConeLexicographicSquare) (T1Space TopologyByExample.ConeLexicographicSquare) h15 (fact4 branchAxiom1)
  exact h14
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := by
  have h16 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space TopologyByExample.ConeLexicographicSquare) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (T0Space TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-t0» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space TopologyByExample.ConeLexicographicSquare) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (T0Space TopologyByExample.ConeLexicographicSquare)))
  have h1 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := propLogic82 (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (T0Space TopologyByExample.ConeLexicographicSquare) (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h16 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact6 branchAxiom1) (fact7 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := by
  have h18 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T1Space TopologyByExample.ConeLexicographicSquare) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (T1Space TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-t1» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T1Space TopologyByExample.ConeLexicographicSquare) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (T1Space TopologyByExample.ConeLexicographicSquare)))
  have h17 : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := propLogic82 (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (T1Space TopologyByExample.ConeLexicographicSquare) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h18 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact1 branchAxiom1) (fact4 branchAxiom1)
  exact h17
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := by
  have h20 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T2Space TopologyByExample.ConeLexicographicSquare) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (T2Space TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-t2» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T2Space TopologyByExample.ConeLexicographicSquare) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (T2Space TopologyByExample.ConeLexicographicSquare)))
  have h19 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := propLogic82 (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (T2Space TopologyByExample.ConeLexicographicSquare) (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h20 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact0 branchAxiom1) (fact3 branchAxiom1)
  exact h19
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by exact TopologyByExample.GoodManifold.normalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h26 : (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.t1-implies-r0» (X := X) : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h25 : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h26 (fact1 branchAxiom1)
  exact h25
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h27 : (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.normal-r0-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h24 : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic4 (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h27 (fact11 branchAxiom1) (fact12 branchAxiom1)
  exact h24
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h28 : (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : T0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h23 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic6 (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h28 (fact13 branchAxiom1) (fact6 branchAxiom1)
  exact h23
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T25Space (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h29 : (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h22 : T25Space (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h29 (fact14 branchAxiom1)
  exact h22
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare := by
  have h33 : (CompactSpace TopologyByExample.ConeLexicographicSquare) → (WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    let : CompactSpace TopologyByExample.ConeLexicographicSquare := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare)
  have h32 : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare := propLogic0 (CompactSpace TopologyByExample.ConeLexicographicSquare) (WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare) h33 (fact16 branchAxiom1)
  exact h32
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace TopologyByExample.ConeLexicographicSquare := by
  have h34 : (T2Space TopologyByExample.ConeLexicographicSquare) → (WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare) → (RegularSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1 h2
    let : T2Space TopologyByExample.ConeLexicographicSquare := h1
    let : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare := h2
    exact («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := X) : RegularSpace TopologyByExample.ConeLexicographicSquare)
  have h31 : RegularSpace TopologyByExample.ConeLexicographicSquare := propLogic4 (RegularSpace TopologyByExample.ConeLexicographicSquare) (T2Space TopologyByExample.ConeLexicographicSquare) (WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare) h34 (fact3 branchAxiom1) (fact17 branchAxiom1)
  exact h31
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T25Space TopologyByExample.ConeLexicographicSquare := by
  have h35 : (T0Space TopologyByExample.ConeLexicographicSquare) → (RegularSpace TopologyByExample.ConeLexicographicSquare) → (T25Space TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1 h2
    let : T0Space TopologyByExample.ConeLexicographicSquare := h1
    let : RegularSpace TopologyByExample.ConeLexicographicSquare := h2
    exact («conditional_rule.t0-regular-implies-urysohn» (X := X) : T25Space TopologyByExample.ConeLexicographicSquare)
  have h30 : T25Space TopologyByExample.ConeLexicographicSquare := propLogic5 (RegularSpace TopologyByExample.ConeLexicographicSquare) (T0Space TopologyByExample.ConeLexicographicSquare) (T25Space TopologyByExample.ConeLexicographicSquare) h35 (fact7 branchAxiom1) (fact18 branchAxiom1)
  exact h30
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := by
  have h36 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T25Space TopologyByExample.ConeLexicographicSquare) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (T25Space TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-urysohn» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T25Space TopologyByExample.ConeLexicographicSquare) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (T25Space TopologyByExample.ConeLexicographicSquare)))
  have h21 : T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := propLogic82 (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (T25Space TopologyByExample.ConeLexicographicSquare) (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h36 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact15 branchAxiom1) (fact19 branchAxiom1)
  exact h21
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare := by
  have h41 : (CompactSpace TopologyByExample.ConeLexicographicSquare) → (T2Space TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1 h2
    let : CompactSpace TopologyByExample.ConeLexicographicSquare := h1
    let : T2Space TopologyByExample.ConeLexicographicSquare := h2
    exact («conditional_rule.compact-hausdorff-implies-realcompact» (X := X) : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare)
  have h40 : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare := propLogic6 (CompactSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare) (T2Space TopologyByExample.ConeLexicographicSquare) h41 (fact16 branchAxiom1) (fact3 branchAxiom1)
  exact h40
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare := by
  have h42 : (TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare) → (CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    let : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare := h1
    exact («conditional_rule.realcompact-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare)
  have h39 : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare := propLogic1 (CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare) h42 (fact21 branchAxiom1)
  exact h39
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ConeLexicographicSquare := by
  have h43 : (CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare) → (T0Space TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1 h2
    let : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare := h1
    let : T0Space TopologyByExample.ConeLexicographicSquare := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ConeLexicographicSquare)
  have h38 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ConeLexicographicSquare := propLogic6 (CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ConeLexicographicSquare) (T0Space TopologyByExample.ConeLexicographicSquare) h43 (fact22 branchAxiom1) (fact7 branchAxiom1)
  exact h38
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := by
  have h44 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-functionally-hausdorff» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ConeLexicographicSquare)))
  have h37 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := propLogic85 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h44 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact14 branchAxiom1) (fact23 branchAxiom1)
  exact h37
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h47 : (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h46 : RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h47 (fact13 branchAxiom1)
  exact h46
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := by
  have h48 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace TopologyByExample.ConeLexicographicSquare) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (RegularSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace TopologyByExample.ConeLexicographicSquare) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (RegularSpace TopologyByExample.ConeLexicographicSquare)))
  have h45 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := propLogic82 (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (RegularSpace TopologyByExample.ConeLexicographicSquare) (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h48 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact25 branchAxiom1) (fact18 branchAxiom1)
  exact h45
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := by
  have h50 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-completely-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare)))
  have h49 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := propLogic85 (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare) (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h50 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact13 branchAxiom1) (fact22 branchAxiom1)
  exact h49
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace TopologyByExample.ConeLexicographicSquare := by
  have h53 : (CompactSpace TopologyByExample.ConeLexicographicSquare) → (T2Space TopologyByExample.ConeLexicographicSquare) → (NormalSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1 h2
    let : CompactSpace TopologyByExample.ConeLexicographicSquare := h1
    let : T2Space TopologyByExample.ConeLexicographicSquare := h2
    exact («conditional_rule.compact-t2-implies-normal» (X := X) : NormalSpace TopologyByExample.ConeLexicographicSquare)
  have h52 : NormalSpace TopologyByExample.ConeLexicographicSquare := propLogic6 (CompactSpace TopologyByExample.ConeLexicographicSquare) (NormalSpace TopologyByExample.ConeLexicographicSquare) (T2Space TopologyByExample.ConeLexicographicSquare) h53 (fact16 branchAxiom1) (fact3 branchAxiom1)
  exact h52
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := by
  have h54 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace TopologyByExample.ConeLexicographicSquare) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (NormalSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace TopologyByExample.ConeLexicographicSquare) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (NormalSpace TopologyByExample.ConeLexicographicSquare)))
  have h51 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := propLogic82 (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (NormalSpace TopologyByExample.ConeLexicographicSquare) (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h54 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact11 branchAxiom1) (fact28 branchAxiom1)
  exact h51
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := by
  have h56 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-completely-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)))
  have h55 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := propLogic81 (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h56 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact30 branchAxiom1)
  exact h55
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) := by
  have h59 : (PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) → (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    let : PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)
  have h58 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) := propLogic7 (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) (PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) h59 (fact30 branchAxiom1)
  exact h58
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := by
  have h60 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-perfectly-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare)))
  have h57 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := propLogic80 (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h60 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact32 branchAxiom1)
  exact h57
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h64 : (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h63 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h64 (fact34 branchAxiom1)
  exact h63
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h65 : (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h62 : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h65 (fact35 branchAxiom1)
  exact h62
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.arcConnectedSpace
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare := by
  have h68 : (TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    let : TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare)
  have h67 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare := propLogic0 (TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare) h68 (fact37 branchAxiom1)
  exact h67
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace TopologyByExample.ConeLexicographicSquare := by
  have h69 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare) → (PreconnectedSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.ConeLexicographicSquare)
  have h66 : PreconnectedSpace TopologyByExample.ConeLexicographicSquare := propLogic1 (PreconnectedSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare) h69 (fact38 branchAxiom1)
  exact h66
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := by
  have h70 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace TopologyByExample.ConeLexicographicSquare) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (PreconnectedSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace TopologyByExample.ConeLexicographicSquare) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (PreconnectedSpace TopologyByExample.ConeLexicographicSquare)))
  have h61 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := propLogic85 (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (PreconnectedSpace TopologyByExample.ConeLexicographicSquare) (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h70 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact36 branchAxiom1) (fact39 branchAxiom1)
  exact h61
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := by
  have h72 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare)))
  have h71 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := propLogic82 (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h72 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact35 branchAxiom1) (fact38 branchAxiom1)
  exact h71
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := by
  have h74 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare)))
  have h73 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := propLogic85 (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h74 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact34 branchAxiom1) (fact37 branchAxiom1)
  exact h73
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h78 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h77 : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h78 (fact43 branchAxiom1)
  exact h77
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h79 : (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h76 : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h79 (fact44 branchAxiom1)
  exact h76
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := by
  have h80 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-locally-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare)))
  have h75 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := propLogic82 (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare) (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h80 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact45 branchAxiom1) (fact46 branchAxiom1)
  exact h75
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := by
  have h82 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-locally-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare)))
  have h81 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := propLogic80 (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h82 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact48 branchAxiom1)
  exact h81
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ConeLexicographicSquare) := by
  have h85 : (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ConeLexicographicSquare) → (LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ConeLexicographicSquare := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare)
  have h84 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ConeLexicographicSquare) := propLogic10 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ConeLexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) h85 (fact48 branchAxiom1)
  exact h84
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := by
  have h86 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-locally-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ConeLexicographicSquare)))
  have h83 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := propLogic80 (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h86 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact50 branchAxiom1)
  exact h83
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(IndiscreteTopology TopologyByExample.ConeLexicographicSquare) := by
  have h92 : (IndiscreteTopology TopologyByExample.ConeLexicographicSquare) → (LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    let : IndiscreteTopology TopologyByExample.ConeLexicographicSquare := h1
    exact («conditional_rule.indiscrete-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare)
  have h91 : ¬(IndiscreteTopology TopologyByExample.ConeLexicographicSquare) := propLogic10 (IndiscreteTopology TopologyByExample.ConeLexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) h92 (fact48 branchAxiom1)
  exact h91
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(Subsingleton TopologyByExample.ConeLexicographicSquare) := by
  have h93 : (Subsingleton TopologyByExample.ConeLexicographicSquare) → (IndiscreteTopology TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    let : Subsingleton TopologyByExample.ConeLexicographicSquare := h1
    exact («conditional_rule.subsingleton-implies-indiscrete» (X := X) : IndiscreteTopology TopologyByExample.ConeLexicographicSquare)
  have h90 : ¬(Subsingleton TopologyByExample.ConeLexicographicSquare) := propLogic7 (IndiscreteTopology TopologyByExample.ConeLexicographicSquare) (Subsingleton TopologyByExample.ConeLexicographicSquare) h93 (fact52 branchAxiom1)
  exact h90
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ConeLexicographicSquare) := by
  have h94 : (TopologyByExample.BiconnectedSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare) → (Subsingleton TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1 h2
    let : TopologyByExample.BiconnectedSpace TopologyByExample.ConeLexicographicSquare := h1
    let : TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare := h2
    exact («conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.ConeLexicographicSquare)
  have h89 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ConeLexicographicSquare) := propLogic19 (TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.BiconnectedSpace TopologyByExample.ConeLexicographicSquare) (Subsingleton TopologyByExample.ConeLexicographicSquare) h94 (fact37 branchAxiom1) (fact53 branchAxiom1)
  exact h89
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ConeLexicographicSquare) := by
  have h95 : (TopologyByExample.HasDispersionPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.BiconnectedSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    let : TopologyByExample.HasDispersionPoint TopologyByExample.ConeLexicographicSquare := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace TopologyByExample.ConeLexicographicSquare)
  have h88 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ConeLexicographicSquare) := propLogic7 (TopologyByExample.BiconnectedSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasDispersionPoint TopologyByExample.ConeLexicographicSquare) h95 (fact54 branchAxiom1)
  exact h88
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := by
  have h96 : Nontrivial (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
  have h97 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.HasDispersionPoint TopologyByExample.ConeLexicographicSquare))) := by
    clear * - h96
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    let : Nontrivial (TopologyByExample.GoodManifold.Space branchAxiom1) := h96
    exact («conditional_rule.wedge-not-biconnected-right» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.HasDispersionPoint TopologyByExample.ConeLexicographicSquare)))
  have h87 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := propLogic76 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (PreconnectedSpace TopologyByExample.ConeLexicographicSquare) (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasDispersionPoint TopologyByExample.ConeLexicographicSquare) h97 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact36 branchAxiom1) (fact39 branchAxiom1) (fact55 branchAxiom1)
  exact h87
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := by
  have h99 : (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))
  have h98 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := propLogic7 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) h99 (fact56 branchAxiom1)
  exact h98
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ConeLexicographicSquare) := by
  have h102 : (TopologyByExample.StronglyConnectedSpace TopologyByExample.ConeLexicographicSquare) → (CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare) → (IndiscreteTopology TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.ConeLexicographicSquare := h1
    let : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare := h2
    exact («conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := X) : IndiscreteTopology TopologyByExample.ConeLexicographicSquare)
  have h101 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ConeLexicographicSquare) := propLogic13 (CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare) (IndiscreteTopology TopologyByExample.ConeLexicographicSquare) (TopologyByExample.StronglyConnectedSpace TopologyByExample.ConeLexicographicSquare) h102 (fact22 branchAxiom1) (fact52 branchAxiom1)
  exact h101
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := by
  have h103 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-strongly-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.ConeLexicographicSquare)))
  have h100 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := propLogic80 (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (TopologyByExample.StronglyConnectedSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h103 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact58 branchAxiom1)
  exact h100
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConeLexicographicSquare) := by
  have h106 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare) → (Subsingleton TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConeLexicographicSquare := h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare := h2
    exact («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.ConeLexicographicSquare)
  have h105 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConeLexicographicSquare) := propLogic13 (TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare) (Subsingleton TopologyByExample.ConeLexicographicSquare) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConeLexicographicSquare) h106 (fact38 branchAxiom1) (fact53 branchAxiom1)
  exact h105
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := by
  have h107 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-totally-path-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConeLexicographicSquare)))
  have h104 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := propLogic80 (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h107 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact60 branchAxiom1)
  exact h104
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) := by
  have h111 : (LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare) → (ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) → (LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1 h2
    let : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := h1
    let : ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare)
  have h110 : ¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) := propLogic17 (LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) (ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) h111 (fact46 branchAxiom1) (fact48 branchAxiom1)
  exact h110
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare) := by
  have h112 : (T2Space TopologyByExample.ConeLexicographicSquare) → (TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare) → (WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare) → (ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1 h2 h3
    let : T2Space TopologyByExample.ConeLexicographicSquare := h1
    let : TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare := h2
    let : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare := h3
    exact («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare)
  have h109 : ¬(TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare) := propLogic18 (T2Space TopologyByExample.ConeLexicographicSquare) (TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare) (WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare) (ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) h112 (fact3 branchAxiom1) (fact17 branchAxiom1) (fact62 branchAxiom1)
  exact h109
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := by
  have h113 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-totally-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare)))
  have h108 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := propLogic80 (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare) (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h113 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact63 branchAxiom1)
  exact h108
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallySeparatedSpace TopologyByExample.ConeLexicographicSquare) := by
  have h116 : (TotallySeparatedSpace TopologyByExample.ConeLexicographicSquare) → (TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    let : TotallySeparatedSpace TopologyByExample.ConeLexicographicSquare := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare)
  have h115 : ¬(TotallySeparatedSpace TopologyByExample.ConeLexicographicSquare) := propLogic7 (TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare) (TotallySeparatedSpace TopologyByExample.ConeLexicographicSquare) h116 (fact63 branchAxiom1)
  exact h115
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := by
  have h117 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallySeparatedSpace TopologyByExample.ConeLexicographicSquare) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TotallySeparatedSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-totally-separated» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallySeparatedSpace TopologyByExample.ConeLexicographicSquare) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TotallySeparatedSpace TopologyByExample.ConeLexicographicSquare)))
  have h114 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := propLogic80 (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (TotallySeparatedSpace TopologyByExample.ConeLexicographicSquare) (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h117 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact65 branchAxiom1)
  exact h114
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := by
  have h119 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-zero-dimensional» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare)))
  have h118 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := propLogic80 (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h119 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact62 branchAxiom1)
  exact h118
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare) := by
  have h122 : (TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare) → (T1Space TopologyByExample.ConeLexicographicSquare) → (TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare := h1
    let : T1Space TopologyByExample.ConeLexicographicSquare := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare)
  have h121 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare) := propLogic63 (TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare) (T1Space TopologyByExample.ConeLexicographicSquare) (TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare) h122 (fact4 branchAxiom1) (fact63 branchAxiom1)
  exact h121
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := by
  have h123 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-scattered» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare)))
  have h120 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := propLogic80 (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h123 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact68 branchAxiom1)
  exact h120
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology TopologyByExample.ConeLexicographicSquare) := by
  have h126 : (DiscreteTopology TopologyByExample.ConeLexicographicSquare) → (ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    let : DiscreteTopology TopologyByExample.ConeLexicographicSquare := h1
    exact («conditional_rule.discrete-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare)
  have h125 : ¬(DiscreteTopology TopologyByExample.ConeLexicographicSquare) := propLogic10 (DiscreteTopology TopologyByExample.ConeLexicographicSquare) (ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) h126 (fact62 branchAxiom1)
  exact h125
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := by
  have h127 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology TopologyByExample.ConeLexicographicSquare) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (DiscreteTopology TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-discrete» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology TopologyByExample.ConeLexicographicSquare) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (DiscreteTopology TopologyByExample.ConeLexicographicSquare)))
  have h124 : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := propLogic81 (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (DiscreteTopology TopologyByExample.ConeLexicographicSquare) (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h127 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact70 branchAxiom1)
  exact h124
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) := by
  have h130 : (TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) → (PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare)
  have h129 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) := propLogic10 (TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) (PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) h130 (fact32 branchAxiom1)
  exact h129
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := by
  have h131 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare)))
  have h128 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := propLogic80 (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h131 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact72 branchAxiom1)
  exact h128
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ConeLexicographicSquare) := by
  have h134 : (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ConeLexicographicSquare) → (LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare) → (LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1 h2
    let : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ConeLexicographicSquare := h1
    let : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := h2
    exact («conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare)
  have h133 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ConeLexicographicSquare) := propLogic63 (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ConeLexicographicSquare) (LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) h134 (fact46 branchAxiom1) (fact48 branchAxiom1)
  exact h133
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := by
  have h135 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ConeLexicographicSquare) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-completely-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ConeLexicographicSquare) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ConeLexicographicSquare)))
  have h132 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := propLogic81 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ConeLexicographicSquare) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h135 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact74 branchAxiom1)
  exact h132
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by exact TopologyByExample.GoodManifold.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := by
  have h137 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.ConeLexicographicSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ConeLexicographicSquare
    exact («conditional_rule.wedge-countably-metacompact» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.ConeLexicographicSquare)))
  have h136 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) := propLogic83 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) (TopologyByExample.CountablyMetacompactSpace TopologyByExample.ConeLexicographicSquare) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h137 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact76 branchAxiom1)
  exact h136
end conditionalProof29
open conditionalProof29 in
theorem conditionalWitness29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) ∧ (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) ∧ (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) ∧ (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) ∧ (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) ∧ (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) ∧ (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) ∧ (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ConeLexicographicSquare)))) :=
  ⟨(fact8 branchAxiom1), (fact9 branchAxiom1), (fact10 branchAxiom1), (fact20 branchAxiom1), (fact24 branchAxiom1), (fact26 branchAxiom1), (fact27 branchAxiom1), (fact29 branchAxiom1), (fact31 branchAxiom1), (fact33 branchAxiom1), (fact40 branchAxiom1), (fact41 branchAxiom1), (fact42 branchAxiom1), (fact47 branchAxiom1), (fact49 branchAxiom1), (fact51 branchAxiom1), (fact56 branchAxiom1), (fact57 branchAxiom1), (fact59 branchAxiom1), (fact61 branchAxiom1), (fact64 branchAxiom1), (fact66 branchAxiom1), (fact67 branchAxiom1), (fact69 branchAxiom1), (fact71 branchAxiom1), (fact73 branchAxiom1), (fact75 branchAxiom1), (fact77 branchAxiom1)⟩

end TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCovering04
