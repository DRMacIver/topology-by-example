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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DieudonnePlank
public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.GoodManifoldConstruction
public import TopologyByExample.Spaces.GoodManifoldProperties
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.NyikosDowker
public import TopologyByExample.Spaces.NyikosPublicationResults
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
public import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableOrdinalSpaces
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
public import TopologyByExample.Theorems.SpecializationPairs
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
# Conditional witness shard 03 for `connectedness-separation-covering`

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

namespace TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCovering03
open TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCoveringCore

namespace conditionalProof1
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ) := by
  have h6 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h6
  have h5 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    let h_uncountable := h6
    exact (TopologyByExample.Fortissimo.almostDiscreteSpace))
  exact h5
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ) := by
  have h7 : (TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ)) → (TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1
    let : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.almost-discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ))
  have h4 : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ) := propLogic0 (TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ)) (TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ)) h7 (fact0 branchAxiom1)
  exact h4
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.Fortissimo ℝ) := by
  have h8 : (TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ)) → (T0Space (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space (TopologyByExample.Fortissimo ℝ))
  have h3 : T0Space (TopologyByExample.Fortissimo ℝ) := propLogic0 (TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ)) (T0Space (TopologyByExample.Fortissimo ℝ)) h8 (fact1 branchAxiom1)
  exact h3
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h10 : TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    exact (TopologyByExample.OrdinalSpace.scatteredSpace))
  exact h10
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h11 : (TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1
    let : TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h9 : T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic0 (TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h11 (fact3 branchAxiom1)
  exact h9
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h12 : (T0Space (TopologyByExample.Fortissimo ℝ)) → (T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (T0Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : T0Space (TopologyByExample.Fortissimo ℝ) := h1
    let : T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.product-t0.forward» (X := X) (Y := Y) : T0Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h2 : T0Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic5 (T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T0Space (TopologyByExample.Fortissimo ℝ)) (T0Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) h12 (fact2 branchAxiom1) (fact4 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h14 : (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h13 : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic0 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h14 (fact6 branchAxiom1)
  exact h13
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h15 : ((T0Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T0Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T0Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h1 : T0Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (T0Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (T0Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h15 (fact5 branchAxiom1) (fact7 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ) := by
  have h22 : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.zeroDimensionalSpace))
  exact h22
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ) := by
  have h23 : (ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ)) → (CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1
    let : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ))
  have h21 : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ) := propLogic1 (CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ)) (ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ)) h23 (fact9 branchAxiom1)
  exact h21
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.Fortissimo ℝ) := by
  have h24 : (CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ)) → (RegularSpace (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1
    let : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (TopologyByExample.Fortissimo ℝ))
  have h20 : RegularSpace (TopologyByExample.Fortissimo ℝ) := propLogic0 (CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ)) (RegularSpace (TopologyByExample.Fortissimo ℝ)) h24 (fact10 branchAxiom1)
  exact h20
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : R0Space (TopologyByExample.Fortissimo ℝ) := by
  have h25 : (RegularSpace (TopologyByExample.Fortissimo ℝ)) → (R0Space (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1
    let : RegularSpace (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.regular-implies-r0» (X := X) : R0Space (TopologyByExample.Fortissimo ℝ))
  have h19 : R0Space (TopologyByExample.Fortissimo ℝ) := propLogic1 (R0Space (TopologyByExample.Fortissimo ℝ)) (RegularSpace (TopologyByExample.Fortissimo ℝ)) h25 (fact11 branchAxiom1)
  exact h19
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.Fortissimo ℝ) := by
  have h26 : (R0Space (TopologyByExample.Fortissimo ℝ)) → (T0Space (TopologyByExample.Fortissimo ℝ)) → (T1Space (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1 h2
    let : R0Space (TopologyByExample.Fortissimo ℝ) := h1
    let : T0Space (TopologyByExample.Fortissimo ℝ) := h2
    exact («conditional_rule.r0-t0-implies-t1» (X := X) : T1Space (TopologyByExample.Fortissimo ℝ))
  have h18 : T1Space (TopologyByExample.Fortissimo ℝ) := propLogic20 (R0Space (TopologyByExample.Fortissimo ℝ)) (T0Space (TopologyByExample.Fortissimo ℝ)) (T1Space (TopologyByExample.Fortissimo ℝ)) h26 (fact12 branchAxiom1) (fact2 branchAxiom1)
  exact h18
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), letI := o; OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h29 : ∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), letI := o; OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
      let α := (Ordinal.omega0 + 1 : Ordinal.{0})
      exact (TopologyByExample.OrdinalSpace.linearlyOrderable))
    exact h29
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  first
  | infer_instance
  |
    have h30 : (∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), letI := o; OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
      clear * -
      let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
      intro h1
      exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
    have h28 : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic0 (∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), letI := o; OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h30 (fact14 branchAxiom1)
    exact h28
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h31 : (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1
    let : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h27 : T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic1 (T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h31 (fact15 branchAxiom1)
  exact h27
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h32 : (T1Space (TopologyByExample.Fortissimo ℝ)) → (T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (T1Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : T1Space (TopologyByExample.Fortissimo ℝ) := h1
    let : T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.product-t1.forward» (X := X) (Y := Y) : T1Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h17 : T1Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic5 (T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T1Space (TopologyByExample.Fortissimo ℝ)) (T1Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) h32 (fact13 branchAxiom1) (fact16 branchAxiom1)
  exact h17
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h34 : (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h33 : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic1 (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h34 (fact18 branchAxiom1)
  exact h33
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h35 : ((T1Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T1Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T1Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h16 : T1Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (T1Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (T1Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h35 (fact17 branchAxiom1) (fact19 branchAxiom1)
  exact h16
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.Fortissimo ℝ) := by
  have h40 : (T0Space (TopologyByExample.Fortissimo ℝ)) → (RegularSpace (TopologyByExample.Fortissimo ℝ)) → (T25Space (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1 h2
    let : T0Space (TopologyByExample.Fortissimo ℝ) := h1
    let : RegularSpace (TopologyByExample.Fortissimo ℝ) := h2
    exact («conditional_rule.t0-regular-implies-urysohn» (X := X) : T25Space (TopologyByExample.Fortissimo ℝ))
  have h39 : T25Space (TopologyByExample.Fortissimo ℝ) := propLogic5 (RegularSpace (TopologyByExample.Fortissimo ℝ)) (T0Space (TopologyByExample.Fortissimo ℝ)) (T25Space (TopologyByExample.Fortissimo ℝ)) h40 (fact2 branchAxiom1) (fact11 branchAxiom1)
  exact h39
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Fortissimo ℝ) := by
  have h41 : (T25Space (TopologyByExample.Fortissimo ℝ)) → (T2Space (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1
    let : T25Space (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space (TopologyByExample.Fortissimo ℝ))
  have h38 : T2Space (TopologyByExample.Fortissimo ℝ) := propLogic1 (T2Space (TopologyByExample.Fortissimo ℝ)) (T25Space (TopologyByExample.Fortissimo ℝ)) h41 (fact21 branchAxiom1)
  exact h38
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h42 : (T2Space (TopologyByExample.Fortissimo ℝ)) → (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (T2Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : T2Space (TopologyByExample.Fortissimo ℝ) := h1
    let : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.product-t2.forward» (X := X) (Y := Y) : T2Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h37 : T2Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic5 (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T2Space (TopologyByExample.Fortissimo ℝ)) (T2Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) h42 (fact22 branchAxiom1) (fact15 branchAxiom1)
  exact h37
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h43 : ((T2Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T2Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T2Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h36 : T2Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (T2Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (T2Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h43 (fact23 branchAxiom1) (fact18 branchAxiom1)
  exact h36
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h48 : WeaklyLocallyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    exact (TopologyByExample.OrdinalSpace.weaklyLocallyCompactSpace))
  exact h48
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h49 : (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (WeaklyLocallyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    let : WeaklyLocallyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := X) : RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h47 : RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic4 (RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (WeaklyLocallyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h49 (fact15 branchAxiom1) (fact25 branchAxiom1)
  exact h47
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h50 : (T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (T25Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    let : RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.t0-regular-implies-urysohn» (X := X) : T25Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h46 : T25Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic5 (RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T25Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h50 (fact4 branchAxiom1) (fact26 branchAxiom1)
  exact h46
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h51 : (T25Space (TopologyByExample.Fortissimo ℝ)) → (T25Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (T25Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : T25Space (TopologyByExample.Fortissimo ℝ) := h1
    let : T25Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.product-urysohn.forward» (X := X) (Y := Y) : T25Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h45 : T25Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic5 (T25Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T25Space (TopologyByExample.Fortissimo ℝ)) (T25Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) h51 (fact21 branchAxiom1) (fact27 branchAxiom1)
  exact h45
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h54 : (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := X) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h53 : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic4 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h54 (fact18 branchAxiom1) (fact29 branchAxiom1)
  exact h53
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h55 : (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.t0-regular-implies-urysohn» (X := X) : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h52 : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic5 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h55 (fact7 branchAxiom1) (fact30 branchAxiom1)
  exact h52
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h56 : ((T25Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T25Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-urysohn» (X := X) (Y := Y) : (T25Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T25Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h44 : T25Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (T25Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (T25Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h56 (fact28 branchAxiom1) (fact31 branchAxiom1)
  exact h44
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Fortissimo ℝ) := by
  have h60 : (CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ)) → (T0Space (TopologyByExample.Fortissimo ℝ)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ) := h1
    let : T0Space (TopologyByExample.Fortissimo ℝ) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Fortissimo ℝ))
  have h59 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Fortissimo ℝ) := propLogic6 (CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Fortissimo ℝ)) (T0Space (TopologyByExample.Fortissimo ℝ)) h60 (fact10 branchAxiom1) (fact2 branchAxiom1)
  exact h59
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h63 : (RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (WeaklyLocallyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (CompletelyRegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    let : WeaklyLocallyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := X) : CompletelyRegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h62 : CompletelyRegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic4 (CompletelyRegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (WeaklyLocallyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h63 (fact26 branchAxiom1) (fact25 branchAxiom1)
  exact h62
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h64 : (CompletelyRegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TopologyByExample.FunctionallyHausdorffSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : CompletelyRegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    let : T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h61 : TopologyByExample.FunctionallyHausdorffSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic6 (CompletelyRegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologyByExample.FunctionallyHausdorffSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h64 (fact34 branchAxiom1) (fact4 branchAxiom1)
  exact h61
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h65 : (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Fortissimo ℝ)) → (TopologyByExample.FunctionallyHausdorffSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Fortissimo ℝ) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.product-functionally-hausdorff.forward» (X := X) (Y := Y) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h58 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic5 (TopologyByExample.FunctionallyHausdorffSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Fortissimo ℝ)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) h65 (fact33 branchAxiom1) (fact35 branchAxiom1)
  exact h58
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h68 : (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h67 : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic1 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h68 (fact37 branchAxiom1)
  exact h67
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h69 : (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h66 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic6 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h69 (fact38 branchAxiom1) (fact7 branchAxiom1)
  exact h66
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h70 : ((TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-functionally-hausdorff» (X := X) (Y := Y) : (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h57 : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h70 (fact36 branchAxiom1) (fact39 branchAxiom1)
  exact h57
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h73 : (RegularSpace (TopologyByExample.Fortissimo ℝ)) → (RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (RegularSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : RegularSpace (TopologyByExample.Fortissimo ℝ) := h1
    let : RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.product-regular.forward» (X := X) (Y := Y) : RegularSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h72 : RegularSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic5 (RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (RegularSpace (TopologyByExample.Fortissimo ℝ)) (RegularSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) h73 (fact11 branchAxiom1) (fact26 branchAxiom1)
  exact h72
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h74 : ((RegularSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (RegularSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-regular» (X := X) (Y := Y) : (RegularSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (RegularSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h71 : RegularSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (RegularSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (RegularSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h74 (fact41 branchAxiom1) (fact30 branchAxiom1)
  exact h71
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h77 : (CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ)) → (CompletelyRegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ) := h1
    let : CompletelyRegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.product-completely-regular.forward» (X := X) (Y := Y) : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h76 : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic5 (CompletelyRegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ)) (CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) h77 (fact10 branchAxiom1) (fact34 branchAxiom1)
  exact h76
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h78 : ((CompletelyRegularSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h75 : CompletelyRegularSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (CompletelyRegularSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h78 (fact43 branchAxiom1) (fact38 branchAxiom1)
  exact h75
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ) := by
  have h83 : (TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ)) → (CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1
    let : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.almost-discrete-implies-completely-normal» (X := X) : CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ))
  have h82 : CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ) := propLogic0 (TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ)) (CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ)) h83 (fact0 branchAxiom1)
  exact h82
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.Fortissimo ℝ) := by
  have h84 : (CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ)) → (NormalSpace (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1
    let : CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (TopologyByExample.Fortissimo ℝ))
  have h81 : NormalSpace (TopologyByExample.Fortissimo ℝ) := propLogic0 (CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ)) (NormalSpace (TopologyByExample.Fortissimo ℝ)) h84 (fact45 branchAxiom1)
  exact h81
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LindelofSpace (TopologyByExample.Fortissimo ℝ) := by
  have h87 : LindelofSpace (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.lindelofSpace))
  exact h87
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace (TopologyByExample.Fortissimo ℝ) := by
  have h88 : (RegularSpace (TopologyByExample.Fortissimo ℝ)) → (LindelofSpace (TopologyByExample.Fortissimo ℝ)) → (ParacompactSpace (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1 h2
    let : RegularSpace (TopologyByExample.Fortissimo ℝ) := h1
    let : LindelofSpace (TopologyByExample.Fortissimo ℝ) := h2
    exact («conditional_rule.regular-lindelof-implies-paracompact» (X := X) : ParacompactSpace (TopologyByExample.Fortissimo ℝ))
  have h86 : ParacompactSpace (TopologyByExample.Fortissimo ℝ) := propLogic21 (LindelofSpace (TopologyByExample.Fortissimo ℝ)) (ParacompactSpace (TopologyByExample.Fortissimo ℝ)) (RegularSpace (TopologyByExample.Fortissimo ℝ)) h88 (fact11 branchAxiom1) (fact47 branchAxiom1)
  exact h86
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.Fortissimo ℝ) := by
  have h89 : (ParacompactSpace (TopologyByExample.Fortissimo ℝ)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1
    let : ParacompactSpace (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.paracompact-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.Fortissimo ℝ))
  have h85 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.Fortissimo ℝ) := propLogic1 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.Fortissimo ℝ)) (ParacompactSpace (TopologyByExample.Fortissimo ℝ)) h89 (fact48 branchAxiom1)
  exact h85
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h91 : ¬Order.IsSuccLimit ((Ordinal.omega0 + 1 : Ordinal.{0})) := TopologyByExample.OrdinalSpace.not_isSuccLimit_omega0_add_one
  have h90 : CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    let h_successor := h91
    exact (TopologyByExample.OrdinalSpace.compactSpace h_successor))
  exact h90
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h94 : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := TopologyByExample.OrdinalSpace.countable_Iio_omega0_add_one
  have h93 : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    let h_countable := h94
    exact (inferInstance))
  exact h93
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h97 : (CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (CountablyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1
    let : CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    exact («conditional_rule.compact-implies-countably-compact» (X := X) : CountablyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h96 : CountablyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic0 (CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (CountablyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h97 (fact50 branchAxiom1)
  exact h96
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  first
  | infer_instance
  |
    have h101 : (∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), letI := o; OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (CompletelyNormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
      clear * -
      let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
      intro h1
      exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
    have h100 : CompletelyNormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic1 (CompletelyNormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), letI := o; OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h101 (fact14 branchAxiom1)
    exact h100
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h102 : (CompletelyNormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (NormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1
    let : CompletelyNormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h99 : NormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic0 (CompletelyNormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (NormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h102 (fact53 branchAxiom1)
  exact h99
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h103 : (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (NormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (PerfectlyNormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2 h3
    let : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    let : T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    let : NormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h3
    exact («conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h98 : PerfectlyNormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic85 (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (NormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (PerfectlyNormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h103 (fact51 branchAxiom1) (fact16 branchAxiom1) (fact54 branchAxiom1)
  exact h98
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h104 : (CountablyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (PerfectlyNormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (FirstCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : CountablyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    let : PerfectlyNormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := X) : FirstCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h95 : FirstCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic6 (CountablyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (FirstCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (PerfectlyNormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h104 (fact52 branchAxiom1) (fact55 branchAxiom1)
  exact h95
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SecondCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h105 : (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (FirstCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (SecondCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    let : FirstCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.countable-first-countable-implies-second-countable» (X := X) : SecondCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h92 : SecondCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic20 (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (FirstCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (SecondCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h105 (fact51 branchAxiom1) (fact56 branchAxiom1)
  exact h92
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h106 : (((NormalSpace (TopologyByExample.Fortissimo ℝ)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.Fortissimo ℝ)) → (CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (SecondCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (NormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) ∧ ((CompactSpace (TopologyByExample.Fortissimo ℝ)) → (RegularSpace (TopologyByExample.Fortissimo ℝ)) → (SecondCountableTopology (TopologyByExample.Fortissimo ℝ)) → (NormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TopologyByExample.CountablyParacompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (NormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    exact («conditional_rule.product-normal-compact-regular-second-countable» (X := X) (Y := Y) : ((NormalSpace (TopologyByExample.Fortissimo ℝ)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.Fortissimo ℝ)) → (CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (SecondCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (NormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) ∧ ((CompactSpace (TopologyByExample.Fortissimo ℝ)) → (RegularSpace (TopologyByExample.Fortissimo ℝ)) → (SecondCountableTopology (TopologyByExample.Fortissimo ℝ)) → (NormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TopologyByExample.CountablyParacompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (NormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))))
  have h80 : NormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic86 (CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (CompactSpace (TopologyByExample.Fortissimo ℝ)) (TopologyByExample.CountablyParacompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.Fortissimo ℝ)) (NormalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (NormalSpace (TopologyByExample.Fortissimo ℝ)) (NormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (RegularSpace (TopologyByExample.Fortissimo ℝ)) (SecondCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (SecondCountableTopology (TopologyByExample.Fortissimo ℝ)) h106 (fact46 branchAxiom1) (fact49 branchAxiom1) (fact50 branchAxiom1) (fact26 branchAxiom1) (fact57 branchAxiom1)
  exact h80
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h108 : (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h107 : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic0 (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h108 (fact59 branchAxiom1)
  exact h107
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h109 : ((NormalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (NormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-normal» (X := X) (Y := Y) : (NormalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (NormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h79 : NormalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (NormalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (NormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h109 (fact58 branchAxiom1) (fact60 branchAxiom1)
  exact h79
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := TopologyByExample.DieudonnePlank.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h111 : ((CompletelyNormalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-completely-normal» (X := X) (Y := Y) : (CompletelyNormalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h110 : ¬(CompletelyNormalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (CompletelyNormalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h111 (fact62 branchAxiom1)
  exact h110
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h114 : (PerfectlyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) → (CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h113 : ¬(PerfectlyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic7 (CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (PerfectlyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) h114 (fact62 branchAxiom1)
  exact h113
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h115 : ((PerfectlyNormalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (PerfectlyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-perfectly-normal» (X := X) (Y := Y) : (PerfectlyNormalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (PerfectlyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h112 : ¬(PerfectlyNormalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (PerfectlyNormalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (PerfectlyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h115 (fact64 branchAxiom1)
  exact h112
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h118 : Nonempty (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.Fortissimo ℝ) := h118
  have h120 : Ordinal.omega0 < ((Ordinal.omega0 + 1 : Ordinal.{0})) := TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one
  have h119 : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    let h_above_omega := h120
    exact (⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩))
  let : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h119
  have h117 : Nonempty (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := inferInstance
  have h121 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  have h122 : (((PreconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False)) := by
    clear * - h117 h121
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let : Nonempty (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := h117
    let : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := h121
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False))
  have h116 : ¬(PreconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic9 (PreconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h122
  exact h116
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h125 : Nonempty (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.Fortissimo ℝ) := h125
  have h127 : Ordinal.omega0 < ((Ordinal.omega0 + 1 : Ordinal.{0})) := TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one
  have h126 : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    let h_above_omega := h127
    exact (⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩))
  let : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h126
  have h124 : Nonempty (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := inferInstance
  have h128 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  have h129 : (((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False)) := by
    clear * - h124 h128
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let : Nonempty (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := h124
    let : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := h128
    exact («conditional_rule.sum-not-path-connected» (X := X) (Y := Y) : ((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False))
  have h123 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic9 (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h129
  exact h123
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h131 : (TopologyByExample.ArcConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)
    intro h1
    let : TopologyByExample.ArcConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h130 : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic10 (TopologyByExample.ArcConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h131 (fact67 branchAxiom1)
  exact h130
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h136 : (TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    let : T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h135 : TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic20 (TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h136 (fact3 branchAxiom1) (fact16 branchAxiom1)
  exact h135
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
  have h138 : Ordinal.omega0 < ((Ordinal.omega0 + 1 : Ordinal.{0})) := TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one
  have h137 : ¬(DiscreteTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    let h_above_omega := h138
    exact (TopologyByExample.OrdinalSpace.not_discreteTopology h_above_omega))
  exact h137
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
  have h139 : (LocallyConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (DiscreteTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : LocallyConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    let : TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h134 : ¬(LocallyConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := propLogic12 (DiscreteTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (LocallyConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h139 (fact69 branchAxiom1) (fact70 branchAxiom1)
  exact h134
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h140 : Nonempty (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (inferInstance))
  have h142 : Ordinal.omega0 < ((Ordinal.omega0 + 1 : Ordinal.{0})) := TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one
  have h141 : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    let h_above_omega := h142
    exact (⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩))
  have h143 : ((LocallyConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ↔ (LocallyConnectedSpace (TopologyByExample.Fortissimo ℝ)) ∧ (LocallyConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) := by
    clear * - h140 h141
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    let : Nonempty (TopologyByExample.Fortissimo ℝ) := h140
    let : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h141
    exact («conditional_rule.product-locally-connected» (X := X) (Y := Y) : (LocallyConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ↔ (LocallyConnectedSpace (TopologyByExample.Fortissimo ℝ)) ∧ (LocallyConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))))
  have h133 : ¬(LocallyConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic59 (LocallyConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (LocallyConnectedSpace (TopologyByExample.Fortissimo ℝ)) (LocallyConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) h143 (fact71 branchAxiom1)
  exact h133
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h144 : ((LocallyConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (LocallyConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-locally-connected» (X := X) (Y := Y) : (LocallyConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (LocallyConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h132 : ¬(LocallyConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (LocallyConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (LocallyConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h144 (fact72 branchAxiom1)
  exact h132
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
  have h149 : (TopologyByExample.LocallyArcConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (DiscreteTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    let : TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := X) : DiscreteTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h148 : ¬(TopologyByExample.LocallyArcConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := propLogic12 (DiscreteTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologyByExample.LocallyArcConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h149 (fact3 branchAxiom1) (fact70 branchAxiom1)
  exact h148
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
  have h150 : (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (LocallyPathConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TopologyByExample.LocallyArcConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    let : LocallyPathConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h147 : ¬(LocallyPathConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := propLogic61 (TopologyByExample.LocallyArcConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (LocallyPathConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h150 (fact15 branchAxiom1) (fact74 branchAxiom1)
  exact h147
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h151 : Nonempty (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (inferInstance))
  have h153 : Ordinal.omega0 < ((Ordinal.omega0 + 1 : Ordinal.{0})) := TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one
  have h152 : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    let h_above_omega := h153
    exact (⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩))
  have h154 : ((LocallyPathConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ↔ (LocallyPathConnectedSpace (TopologyByExample.Fortissimo ℝ)) ∧ (LocallyPathConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) := by
    clear * - h151 h152
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    let : Nonempty (TopologyByExample.Fortissimo ℝ) := h151
    let : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h152
    exact («conditional_rule.product-locally-path-connected» (X := X) (Y := Y) : (LocallyPathConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ↔ (LocallyPathConnectedSpace (TopologyByExample.Fortissimo ℝ)) ∧ (LocallyPathConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))))
  have h146 : ¬(LocallyPathConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic59 (LocallyPathConnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (LocallyPathConnectedSpace (TopologyByExample.Fortissimo ℝ)) (LocallyPathConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) h154 (fact75 branchAxiom1)
  exact h146
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h155 : ((LocallyPathConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (LocallyPathConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-locally-path-connected» (X := X) (Y := Y) : (LocallyPathConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (LocallyPathConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h145 : ¬(LocallyPathConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (LocallyPathConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (LocallyPathConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h155 (fact76 branchAxiom1)
  exact h145
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h158 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) → (LocallyPathConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h157 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic10 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (LocallyPathConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) h158 (fact76 branchAxiom1)
  exact h157
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h159 : ((TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-locally-arc-connected» (X := X) (Y := Y) : (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h156 : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h159 (fact78 branchAxiom1)
  exact h156
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h161 : (TopologyByExample.BiconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (PreconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)
    intro h1
    let : TopologyByExample.BiconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := h1
    exact («conditional_rule.biconnected-implies-connected» (X := X) : PreconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h160 : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic10 (TopologyByExample.BiconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (PreconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h161 (fact66 branchAxiom1)
  exact h160
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h163 : (TopologyByExample.HasDispersionPoint ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (TopologyByExample.BiconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)
    intro h1
    let : TopologyByExample.HasDispersionPoint ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h162 : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic7 (TopologyByExample.BiconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.HasDispersionPoint ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h163 (fact80 branchAxiom1)
  exact h162
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h166 : Nonempty (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.Fortissimo ℝ) := h166
  have h168 : Ordinal.omega0 < ((Ordinal.omega0 + 1 : Ordinal.{0})) := TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one
  have h167 : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    let h_above_omega := h168
    exact (⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩))
  let : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h167
  have h165 : Nonempty (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := inferInstance
  have h169 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  have h170 : (((TopologyByExample.StronglyConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False)) := by
    clear * - h165 h169
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let : Nonempty (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := h165
    let : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := h169
    exact («conditional_rule.sum-not-strongly-connected» (X := X) (Y := Y) : ((TopologyByExample.StronglyConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False))
  have h164 : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic9 (TopologyByExample.StronglyConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h170
  exact h164
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ) := by
  have h176 : (ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ)) → (T0Space (TopologyByExample.Fortissimo ℝ)) → (TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1 h2
    let : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ) := h1
    let : T0Space (TopologyByExample.Fortissimo ℝ) := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ))
  have h175 : TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ) := propLogic21 (T0Space (TopologyByExample.Fortissimo ℝ)) (TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ)) (ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ)) h176 (fact9 branchAxiom1) (fact2 branchAxiom1)
  exact h175
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ) := by
  have h177 : (TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ)) → (TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ))
  have h174 : TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ) := propLogic1 (TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ)) (TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ)) h177 (fact83 branchAxiom1)
  exact h174
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Fortissimo ℝ) := by
  have h178 : (TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1
    let : TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Fortissimo ℝ))
  have h173 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Fortissimo ℝ) := propLogic0 (TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Fortissimo ℝ)) h178 (fact84 branchAxiom1)
  exact h173
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h180 : (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TopologyByExample.TotallyPathDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    let : T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.countable-t1-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h179 : TopologyByExample.TotallyPathDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic20 (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologyByExample.TotallyPathDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h180 (fact51 branchAxiom1) (fact16 branchAxiom1)
  exact h179
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h181 : (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Fortissimo ℝ)) → (TopologyByExample.TotallyPathDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Fortissimo ℝ) := h1
    let : TopologyByExample.TotallyPathDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.product-totally-path-disconnected.forward» (X := X) (Y := Y) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h172 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic5 (TopologyByExample.TotallyPathDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Fortissimo ℝ)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) h181 (fact85 branchAxiom1) (fact86 branchAxiom1)
  exact h172
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h184 : (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h183 : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic20 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h184 (fact6 branchAxiom1) (fact19 branchAxiom1)
  exact h183
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h185 : (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h182 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic0 (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h185 (fact88 branchAxiom1)
  exact h182
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h186 : ((TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-totally-path-disconnected» (X := X) (Y := Y) : (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h171 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h186 (fact87 branchAxiom1) (fact89 branchAxiom1)
  exact h171
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h189 : (TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ)) → (TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ) := h1
    let : TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.product-totally-disconnected.forward» (X := X) (Y := Y) : TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h188 : TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic5 (TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ)) (TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) h189 (fact84 branchAxiom1) (fact69 branchAxiom1)
  exact h188
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h190 : ((TotallyDisconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-totally-disconnected» (X := X) (Y := Y) : (TotallyDisconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h187 : TotallyDisconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (TotallyDisconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h190 (fact91 branchAxiom1) (fact88 branchAxiom1)
  exact h187
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h195 : (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (CompletelyRegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    let : CompletelyRegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h194 : ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic5 (CompletelyRegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h195 (fact51 branchAxiom1) (fact34 branchAxiom1)
  exact h194
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h196 : (ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TotallySeparatedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    let : T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h193 : TotallySeparatedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic21 (T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TotallySeparatedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h196 (fact93 branchAxiom1) (fact4 branchAxiom1)
  exact h193
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h197 : (TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ)) → (TotallySeparatedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ) := h1
    let : TotallySeparatedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.product-totally-separated.forward» (X := X) (Y := Y) : TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h192 : TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic5 (TotallySeparatedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ)) (TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) h197 (fact83 branchAxiom1) (fact94 branchAxiom1)
  exact h192
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h199 : (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h198 : TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic21 (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h199 (fact37 branchAxiom1) (fact7 branchAxiom1)
  exact h198
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h200 : ((TotallySeparatedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h191 : TotallySeparatedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (TotallySeparatedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h200 (fact95 branchAxiom1) (fact96 branchAxiom1)
  exact h191
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h203 : (ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ)) → (ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ) := h1
    let : ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.product-zero-dimensional.forward» (X := X) (Y := Y) : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h202 : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic5 (ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ)) (ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) h203 (fact9 branchAxiom1) (fact93 branchAxiom1)
  exact h202
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h204 : ((ZeroDimensionalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-zero-dimensional» (X := X) (Y := Y) : (ZeroDimensionalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h201 : ZeroDimensionalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (ZeroDimensionalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h204 (fact98 branchAxiom1) (fact37 branchAxiom1)
  exact h201
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h207 : (TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ)) → (TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ) := h1
    let : TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.product-scattered.forward» (X := X) (Y := Y) : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h206 : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic5 (TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ)) (TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) h207 (fact1 branchAxiom1) (fact3 branchAxiom1)
  exact h206
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h208 : ((TopologyByExample.ScatteredSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-scattered» (X := X) (Y := Y) : (TopologyByExample.ScatteredSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h205 : TopologyByExample.ScatteredSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (TopologyByExample.ScatteredSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h208 (fact100 branchAxiom1) (fact6 branchAxiom1)
  exact h205
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.Fortissimo ℝ)) := by
  have h213 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h213
  have h212 : ¬(ExtremallyDisconnected (TopologyByExample.Fortissimo ℝ)) := (by
    let X := ℝ
    let h_uncountable := h213
    exact (TopologyByExample.Fortissimo.not_extremallyDisconnected))
  exact h212
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.Fortissimo ℝ)) := by
  have h214 : (DiscreteTopology (TopologyByExample.Fortissimo ℝ)) → (ExtremallyDisconnected (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1
    let : DiscreteTopology (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.discrete-implies-extremally-disconnected» (X := X) : ExtremallyDisconnected (TopologyByExample.Fortissimo ℝ))
  have h211 : ¬(DiscreteTopology (TopologyByExample.Fortissimo ℝ)) := propLogic10 (DiscreteTopology (TopologyByExample.Fortissimo ℝ)) (ExtremallyDisconnected (TopologyByExample.Fortissimo ℝ)) h214 (fact102 branchAxiom1)
  exact h211
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h216 : Ordinal.omega0 < ((Ordinal.omega0 + 1 : Ordinal.{0})) := TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one
  have h215 : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    let h_above_omega := h216
    exact (⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩))
  have h217 : (((DiscreteTopology (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) → (DiscreteTopology (TopologyByExample.Fortissimo ℝ)))) := by
    clear * - h215
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    let : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h215
    exact («conditional_rule.product-discrete-first-factor» (X := X) (Y := Y) : ((DiscreteTopology (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) → (DiscreteTopology (TopologyByExample.Fortissimo ℝ))))
  have h210 : ¬(DiscreteTopology (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic87 (DiscreteTopology (TopologyByExample.Fortissimo ℝ)) (DiscreteTopology (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) h217 (fact103 branchAxiom1)
  exact h210
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h218 : ((DiscreteTopology ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (DiscreteTopology (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (DiscreteTopology (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h209 : ¬(DiscreteTopology ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (DiscreteTopology ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (DiscreteTopology (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) h218 (fact104 branchAxiom1)
  exact h209
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.Fortissimo ℝ)) := by
  have h225 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h225
  have h224 : ¬(Countable (TopologyByExample.Fortissimo ℝ)) := (by
    let X := ℝ
    let h_uncountable := h225
    exact (TopologyByExample.Fortissimo.not_countable))
  exact h224
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.Fortissimo ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h226 : (TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ)) → (∀ S : Set (Set (TopologyByExample.Fortissimo ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (Countable (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1 h2
    let : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := X) (h2 := h2) : Countable (TopologyByExample.Fortissimo ℝ))
  have h223 : ¬(∀ S : Set (Set (TopologyByExample.Fortissimo ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic17 (TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ)) (Countable (TopologyByExample.Fortissimo ℝ)) (∀ S : Set (Set (TopologyByExample.Fortissimo ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) h226 (fact0 branchAxiom1) (fact106 branchAxiom1)
  exact h223
@[nolint unusedArguments]
theorem fact108 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.Fortissimo ℝ)) := by
  have h227 : (TopologicalSpace.SeparableSpace (TopologyByExample.Fortissimo ℝ)) → (∀ S : Set (Set (TopologyByExample.Fortissimo ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1
    let : TopologicalSpace.SeparableSpace (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.separable-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set (TopologyByExample.Fortissimo ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h222 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.Fortissimo ℝ)) := propLogic7 (∀ S : Set (Set (TopologyByExample.Fortissimo ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.Fortissimo ℝ)) h227 (fact107 branchAxiom1)
  exact h222
@[nolint unusedArguments]
theorem fact109 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ)) := by
  have h228 : (TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ)) → (LindelofSpace (TopologyByExample.Fortissimo ℝ)) → (TopologicalSpace.SeparableSpace (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ) := h1
    let : LindelofSpace (TopologyByExample.Fortissimo ℝ) := h2
    exact («conditional_rule.lindelof-metrizable-implies-separable» (X := X) : TopologicalSpace.SeparableSpace (TopologyByExample.Fortissimo ℝ))
  have h221 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ)) := propLogic19 (LindelofSpace (TopologyByExample.Fortissimo ℝ)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ)) (TopologicalSpace.SeparableSpace (TopologyByExample.Fortissimo ℝ)) h228 (fact47 branchAxiom1) (fact108 branchAxiom1)
  exact h221
@[nolint unusedArguments]
theorem fact110 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h229 : Nonempty (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (inferInstance))
  have h231 : Ordinal.omega0 < ((Ordinal.omega0 + 1 : Ordinal.{0})) := TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one
  have h230 : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    let h_above_omega := h231
    exact (⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩))
  have h232 : ((TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ)) ∧ (TopologicalSpace.MetrizableSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) := by
    clear * - h229 h230
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    let : Nonempty (TopologyByExample.Fortissimo ℝ) := h229
    let : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h230
    exact («conditional_rule.product-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ)) ∧ (TopologicalSpace.MetrizableSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))))
  have h220 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic62 (TopologicalSpace.MetrizableSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) h232 (fact109 branchAxiom1)
  exact h220
@[nolint unusedArguments]
theorem fact111 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h233 : ((TopologicalSpace.MetrizableSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h219 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (TopologicalSpace.MetrizableSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h233 (fact110 branchAxiom1)
  exact h219
@[nolint unusedArguments]
theorem fact112 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ)) := by
  have h237 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ))
  have h236 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ)) := propLogic10 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ)) h237 (fact109 branchAxiom1)
  exact h236
@[nolint unusedArguments]
theorem fact113 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h238 : Nonempty (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (inferInstance))
  have h240 : Ordinal.omega0 < ((Ordinal.omega0 + 1 : Ordinal.{0})) := TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one
  have h239 : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    let h_above_omega := h240
    exact (⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩))
  have h241 : ((TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ)) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) := by
    clear * - h238 h239
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    let : Nonempty (TopologyByExample.Fortissimo ℝ) := h238
    let : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h239
    exact («conditional_rule.product-completely-metrizable» (X := X) (Y := Y) : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ)) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))))
  have h235 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic62 (TopologicalSpace.IsCompletelyMetrizableSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ)) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) h241 (fact112 branchAxiom1)
  exact h235
@[nolint unusedArguments]
theorem fact114 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h242 : ((TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-completely-metrizable» (X := X) (Y := Y) : (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h234 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h242 (fact113 branchAxiom1)
  exact h234
@[nolint unusedArguments]
theorem fact115 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by exact TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace _ _
@[nolint unusedArguments]
theorem fact116 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h244 : ((TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-countably-metacompact» (X := X) (Y := Y) : (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ∧ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h243 : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic15 (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h244 (fact115 branchAxiom1)
  exact h243
end conditionalProof1
open conditionalProof1 in
theorem conditionalWitness1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T0Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T1Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T2Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T25Space ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (RegularSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (CompletelyRegularSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (NormalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TotallyDisconnectedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TotallySeparatedSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (ZeroDimensionalSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(DiscreteTopology ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  ⟨(fact8 branchAxiom1), (fact20 branchAxiom1), (fact24 branchAxiom1), (fact32 branchAxiom1), (fact40 branchAxiom1), (fact42 branchAxiom1), (fact44 branchAxiom1), (fact61 branchAxiom1), (fact63 branchAxiom1), (fact65 branchAxiom1), (fact66 branchAxiom1), (fact67 branchAxiom1), (fact68 branchAxiom1), (fact73 branchAxiom1), (fact77 branchAxiom1), (fact79 branchAxiom1), (fact80 branchAxiom1), (fact81 branchAxiom1), (fact82 branchAxiom1), (fact90 branchAxiom1), (fact92 branchAxiom1), (fact97 branchAxiom1), (fact99 branchAxiom1), (fact101 branchAxiom1), (fact105 branchAxiom1), (fact111 branchAxiom1), (fact114 branchAxiom1), (fact116 branchAxiom1)⟩

namespace conditionalProof3
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.ErdosNormExtension := by
  have h4 : (TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension) → (T1Space TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension := h1
    exact («conditional_rule.totally-disconnected-implies-t1» (X := X) : T1Space TopologyByExample.ErdosNormExtension)
  have h3 : T1Space TopologyByExample.ErdosNormExtension := propLogic1 (T1Space TopologyByExample.ErdosNormExtension) (TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension) h4 (fact0 branchAxiom1)
  exact h3
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space TopologyByExample.ErdosNormExtension := by
  have h5 : (T1Space TopologyByExample.ErdosNormExtension) → (T0Space TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1
    let : T1Space TopologyByExample.ErdosNormExtension := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.ErdosNormExtension)
  have h2 : T0Space TopologyByExample.ErdosNormExtension := propLogic1 (T0Space TopologyByExample.ErdosNormExtension) (T1Space TopologyByExample.ErdosNormExtension) h5 (fact1 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h7 : (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h6 : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic0 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h7 (fact3 branchAxiom1)
  exact h6
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h8 : ((T0Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T0Space TopologyByExample.ErdosNormExtension) ∧ (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T0Space TopologyByExample.ErdosNormExtension) ∧ (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h1 : T0Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (T0Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (T0Space TopologyByExample.ErdosNormExtension) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h8 (fact2 branchAxiom1) (fact4 branchAxiom1)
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
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h12 : ((T1Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T1Space TopologyByExample.ErdosNormExtension) ∧ (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T1Space TopologyByExample.ErdosNormExtension) ∧ (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h9 : T1Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (T1Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (T1Space TopologyByExample.ErdosNormExtension) (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h12 (fact1 branchAxiom1) (fact7 branchAxiom1)
  exact h9
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension := inferInstance
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension := by
  have h16 : (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension) → (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension)
  have h15 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension := propLogic0 (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension) (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) h16 (fact9 branchAxiom1)
  exact h15
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.ErdosNormExtension := by
  have h17 : (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) → (T2Space TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.ErdosNormExtension)
  have h14 : T2Space TopologyByExample.ErdosNormExtension := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) (T2Space TopologyByExample.ErdosNormExtension) h17 (fact10 branchAxiom1)
  exact h14
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h18 : ((T2Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T2Space TopologyByExample.ErdosNormExtension) ∧ (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T2Space TopologyByExample.ErdosNormExtension) ∧ (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h13 : T2Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (T2Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (T2Space TopologyByExample.ErdosNormExtension) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h18 (fact11 branchAxiom1) (fact6 branchAxiom1)
  exact h13
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace TopologyByExample.ErdosNormExtension := by
  have h22 : (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) → (RegularSpace TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace TopologyByExample.ErdosNormExtension)
  have h21 : RegularSpace TopologyByExample.ErdosNormExtension := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) (RegularSpace TopologyByExample.ErdosNormExtension) h22 (fact10 branchAxiom1)
  exact h21
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space TopologyByExample.ErdosNormExtension := by
  have h23 : (T0Space TopologyByExample.ErdosNormExtension) → (RegularSpace TopologyByExample.ErdosNormExtension) → (T25Space TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1 h2
    let : T0Space TopologyByExample.ErdosNormExtension := h1
    let : RegularSpace TopologyByExample.ErdosNormExtension := h2
    exact («conditional_rule.t0-regular-implies-urysohn» (X := X) : T25Space TopologyByExample.ErdosNormExtension)
  have h20 : T25Space TopologyByExample.ErdosNormExtension := propLogic5 (RegularSpace TopologyByExample.ErdosNormExtension) (T0Space TopologyByExample.ErdosNormExtension) (T25Space TopologyByExample.ErdosNormExtension) h23 (fact2 branchAxiom1) (fact13 branchAxiom1)
  exact h20
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h26 : (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := X) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h25 : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic4 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h26 (fact6 branchAxiom1) (fact15 branchAxiom1)
  exact h25
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h27 : (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.t0-regular-implies-urysohn» (X := X) : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h24 : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic5 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h27 (fact4 branchAxiom1) (fact16 branchAxiom1)
  exact h24
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h28 : ((T25Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T25Space TopologyByExample.ErdosNormExtension) ∧ (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-urysohn» (X := X) (Y := Y) : (T25Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T25Space TopologyByExample.ErdosNormExtension) ∧ (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h19 : T25Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (T25Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (T25Space TopologyByExample.ErdosNormExtension) (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h28 (fact14 branchAxiom1) (fact17 branchAxiom1)
  exact h19
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SubmetrizableSpace TopologyByExample.ErdosNormExtension := by
  have h32 : (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) → (TopologyByExample.SubmetrizableSpace TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension := h1
    exact («conditional_rule.metrizable-implies-submetrizable» (X := X) : TopologyByExample.SubmetrizableSpace TopologyByExample.ErdosNormExtension)
  have h31 : TopologyByExample.SubmetrizableSpace TopologyByExample.ErdosNormExtension := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) (TopologyByExample.SubmetrizableSpace TopologyByExample.ErdosNormExtension) h32 (fact10 branchAxiom1)
  exact h31
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosNormExtension := by
  have h33 : (TopologyByExample.SubmetrizableSpace TopologyByExample.ErdosNormExtension) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1
    let : TopologyByExample.SubmetrizableSpace TopologyByExample.ErdosNormExtension := h1
    exact («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosNormExtension)
  have h30 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosNormExtension := propLogic1 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosNormExtension) (TopologyByExample.SubmetrizableSpace TopologyByExample.ErdosNormExtension) h33 (fact19 branchAxiom1)
  exact h30
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h36 : (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h35 : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic1 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h36 (fact21 branchAxiom1)
  exact h35
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h37 : (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h34 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic6 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h37 (fact22 branchAxiom1) (fact4 branchAxiom1)
  exact h34
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h38 : ((TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosNormExtension) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-functionally-hausdorff» (X := X) (Y := Y) : (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosNormExtension) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h29 : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosNormExtension) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h38 (fact20 branchAxiom1) (fact23 branchAxiom1)
  exact h29
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h40 : ((RegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (RegularSpace TopologyByExample.ErdosNormExtension) ∧ (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-regular» (X := X) (Y := Y) : (RegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (RegularSpace TopologyByExample.ErdosNormExtension) ∧ (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h39 : RegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (RegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (RegularSpace TopologyByExample.ErdosNormExtension) (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h40 (fact13 branchAxiom1) (fact16 branchAxiom1)
  exact h39
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace TopologyByExample.ErdosNormExtension := by
  have h45 : (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) → (ParacompactSpace TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension := h1
    exact («conditional_rule.metrizable-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.ErdosNormExtension)
  have h44 : ParacompactSpace TopologyByExample.ErdosNormExtension := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) (ParacompactSpace TopologyByExample.ErdosNormExtension) h45 (fact10 branchAxiom1)
  exact h44
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace TopologyByExample.ErdosNormExtension := by
  have h46 : (ParacompactSpace TopologyByExample.ErdosNormExtension) → (T2Space TopologyByExample.ErdosNormExtension) → (NormalSpace TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1 h2
    let : ParacompactSpace TopologyByExample.ErdosNormExtension := h1
    let : T2Space TopologyByExample.ErdosNormExtension := h2
    exact («conditional_rule.paracompact-t2-implies-normal» (X := X) : NormalSpace TopologyByExample.ErdosNormExtension)
  have h43 : NormalSpace TopologyByExample.ErdosNormExtension := propLogic4 (NormalSpace TopologyByExample.ErdosNormExtension) (ParacompactSpace TopologyByExample.ErdosNormExtension) (T2Space TopologyByExample.ErdosNormExtension) h46 (fact26 branchAxiom1) (fact11 branchAxiom1)
  exact h43
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : R0Space TopologyByExample.ErdosNormExtension := by
  have h48 : (T1Space TopologyByExample.ErdosNormExtension) → (R0Space TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1
    let : T1Space TopologyByExample.ErdosNormExtension := h1
    exact («conditional_rule.t1-implies-r0» (X := X) : R0Space TopologyByExample.ErdosNormExtension)
  have h47 : R0Space TopologyByExample.ErdosNormExtension := propLogic1 (R0Space TopologyByExample.ErdosNormExtension) (T1Space TopologyByExample.ErdosNormExtension) h48 (fact1 branchAxiom1)
  exact h47
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace TopologyByExample.ErdosNormExtension := by
  have h49 : (NormalSpace TopologyByExample.ErdosNormExtension) → (R0Space TopologyByExample.ErdosNormExtension) → (CompletelyRegularSpace TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1 h2
    let : NormalSpace TopologyByExample.ErdosNormExtension := h1
    let : R0Space TopologyByExample.ErdosNormExtension := h2
    exact («conditional_rule.normal-r0-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.ErdosNormExtension)
  have h42 : CompletelyRegularSpace TopologyByExample.ErdosNormExtension := propLogic4 (CompletelyRegularSpace TopologyByExample.ErdosNormExtension) (NormalSpace TopologyByExample.ErdosNormExtension) (R0Space TopologyByExample.ErdosNormExtension) h49 (fact27 branchAxiom1) (fact28 branchAxiom1)
  exact h42
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h50 : ((CompletelyRegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CompletelyRegularSpace TopologyByExample.ErdosNormExtension) ∧ (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CompletelyRegularSpace TopologyByExample.ErdosNormExtension) ∧ (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h41 : CompletelyRegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (CompletelyRegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (CompletelyRegularSpace TopologyByExample.ErdosNormExtension) (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h50 (fact29 branchAxiom1) (fact22 branchAxiom1)
  exact h41
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h53 : (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h52 : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic0 (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h53 (fact31 branchAxiom1)
  exact h52
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h54 : ((NormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (NormalSpace TopologyByExample.ErdosNormExtension) ∧ (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-normal» (X := X) (Y := Y) : (NormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (NormalSpace TopologyByExample.ErdosNormExtension) ∧ (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h51 : NormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (NormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (NormalSpace TopologyByExample.ErdosNormExtension) (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h54 (fact27 branchAxiom1) (fact32 branchAxiom1)
  exact h51
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace TopologyByExample.ErdosNormExtension := by
  have h58 : (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) → (PerfectlyNormalSpace TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.ErdosNormExtension)
  have h57 : PerfectlyNormalSpace TopologyByExample.ErdosNormExtension := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) (PerfectlyNormalSpace TopologyByExample.ErdosNormExtension) h58 (fact10 branchAxiom1)
  exact h57
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.ErdosNormExtension := by
  have h59 : (PerfectlyNormalSpace TopologyByExample.ErdosNormExtension) → (CompletelyNormalSpace TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1
    let : PerfectlyNormalSpace TopologyByExample.ErdosNormExtension := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.ErdosNormExtension)
  have h56 : CompletelyNormalSpace TopologyByExample.ErdosNormExtension := propLogic1 (CompletelyNormalSpace TopologyByExample.ErdosNormExtension) (PerfectlyNormalSpace TopologyByExample.ErdosNormExtension) h59 (fact34 branchAxiom1)
  exact h56
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h60 : ((CompletelyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CompletelyNormalSpace TopologyByExample.ErdosNormExtension) ∧ (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-completely-normal» (X := X) (Y := Y) : (CompletelyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CompletelyNormalSpace TopologyByExample.ErdosNormExtension) ∧ (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h55 : CompletelyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (CompletelyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (CompletelyNormalSpace TopologyByExample.ErdosNormExtension) (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h60 (fact35 branchAxiom1) (fact31 branchAxiom1)
  exact h55
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by exact TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace _ _
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h64 : (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h63 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic7 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h64 (fact37 branchAxiom1)
  exact h63
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h65 : (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h62 : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic7 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h65 (fact38 branchAxiom1)
  exact h62
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h66 : ((PerfectlyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (PerfectlyNormalSpace TopologyByExample.ErdosNormExtension) ∧ (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-perfectly-normal» (X := X) (Y := Y) : (PerfectlyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (PerfectlyNormalSpace TopologyByExample.ErdosNormExtension) ∧ (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h61 : ¬(PerfectlyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic15 (PerfectlyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (PerfectlyNormalSpace TopologyByExample.ErdosNormExtension) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h66 (fact39 branchAxiom1)
  exact h61
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h68 : Nonempty TopologyByExample.ErdosNormExtension := inferInstance
  have h69 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  have h70 : (((PreconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False)) := by
    clear * - h68 h69
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let : Nonempty TopologyByExample.ErdosNormExtension := h68
    let : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := h69
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False))
  have h67 : ¬(PreconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic9 (PreconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h70
  exact h67
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h72 : Nonempty TopologyByExample.ErdosNormExtension := inferInstance
  have h73 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  have h74 : (((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False)) := by
    clear * - h72 h73
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let : Nonempty TopologyByExample.ErdosNormExtension := h72
    let : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := h73
    exact («conditional_rule.sum-not-path-connected» (X := X) (Y := Y) : ((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False))
  have h71 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic9 (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h74
  exact h71
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h76 : (TopologyByExample.ArcConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := (TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)
    intro h1
    let : TopologyByExample.ArcConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h75 : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic10 (TopologyByExample.ArcConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h76 (fact42 branchAxiom1)
  exact h75
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SecondCountableTopology TopologyByExample.ErdosNormExtension := inferInstance
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace TopologyByExample.ErdosNormExtension := by
  have h82 : (SecondCountableTopology TopologyByExample.ErdosNormExtension) → (TopologicalSpace.SeparableSpace TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1
    let : SecondCountableTopology TopologyByExample.ErdosNormExtension := h1
    exact («conditional_rule.second-countable-implies-separable» (X := X) : TopologicalSpace.SeparableSpace TopologyByExample.ErdosNormExtension)
  have h81 : TopologicalSpace.SeparableSpace TopologyByExample.ErdosNormExtension := propLogic0 (SecondCountableTopology TopologyByExample.ErdosNormExtension) (TopologicalSpace.SeparableSpace TopologyByExample.ErdosNormExtension) h82 (fact44 branchAxiom1)
  exact h81
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set TopologyByExample.ErdosNormExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have h83 : (TopologicalSpace.SeparableSpace TopologyByExample.ErdosNormExtension) → (∀ S : Set (Set TopologyByExample.ErdosNormExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.ErdosNormExtension := h1
    exact («conditional_rule.separable-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set TopologyByExample.ErdosNormExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h80 : ∀ S : Set (Set TopologyByExample.ErdosNormExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := propLogic1 (∀ S : Set (Set TopologyByExample.ErdosNormExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.ErdosNormExtension) h83 (fact45 branchAxiom1)
  exact h80
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.ErdosNormExtension = Cardinal.continuum := TopologyByExample.ErdosNormExtension.cardinalityContinuum
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum) := by
  have h86 : (Cardinal.mk TopologyByExample.ErdosNormExtension = Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1
    exact («conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := X) (h1 := h1) : ¬(Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum))
  have h85 : ¬(Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum) := propLogic88 (Cardinal.mk TopologyByExample.ErdosNormExtension = Cardinal.continuum) (Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum) h86 (fact47 branchAxiom1)
  exact h85
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable TopologyByExample.ErdosNormExtension) := by
  have h87 : (Countable TopologyByExample.ErdosNormExtension) → (Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1
    let : Countable TopologyByExample.ErdosNormExtension := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum)
  have h84 : ¬(Countable TopologyByExample.ErdosNormExtension) := propLogic7 (Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum) (Countable TopologyByExample.ErdosNormExtension) h87 (fact48 branchAxiom1)
  exact h84
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.ErdosNormExtension) := by
  have h88 : (∀ S : Set (Set TopologyByExample.ErdosNormExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (DiscreteTopology TopologyByExample.ErdosNormExtension) → (Countable TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1 h2
    let : DiscreteTopology TopologyByExample.ErdosNormExtension := h2
    exact («conditional_rule.countable-chain-condition-discrete-implies-countable» (X := X) (h1 := h1) : Countable TopologyByExample.ErdosNormExtension)
  have h79 : ¬(DiscreteTopology TopologyByExample.ErdosNormExtension) := propLogic27 (Countable TopologyByExample.ErdosNormExtension) (∀ S : Set (Set TopologyByExample.ErdosNormExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (DiscreteTopology TopologyByExample.ErdosNormExtension) h88 (fact46 branchAxiom1) (fact49 branchAxiom1)
  exact h79
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace TopologyByExample.ErdosNormExtension) := by
  have h89 : (LocallyConnectedSpace TopologyByExample.ErdosNormExtension) → (TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension) → (DiscreteTopology TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1 h2
    let : LocallyConnectedSpace TopologyByExample.ErdosNormExtension := h1
    let : TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension := h2
    exact («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.ErdosNormExtension)
  have h78 : ¬(LocallyConnectedSpace TopologyByExample.ErdosNormExtension) := propLogic12 (DiscreteTopology TopologyByExample.ErdosNormExtension) (LocallyConnectedSpace TopologyByExample.ErdosNormExtension) (TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension) h89 (fact0 branchAxiom1) (fact50 branchAxiom1)
  exact h78
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h90 : ((LocallyConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (LocallyConnectedSpace TopologyByExample.ErdosNormExtension) ∧ (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-locally-connected» (X := X) (Y := Y) : (LocallyConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (LocallyConnectedSpace TopologyByExample.ErdosNormExtension) ∧ (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h77 : ¬(LocallyConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (LocallyConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (LocallyConnectedSpace TopologyByExample.ErdosNormExtension) (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h90 (fact51 branchAxiom1)
  exact h77
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension := by
  have h94 : (TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension := h1
    exact («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension)
  have h93 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension := propLogic0 (TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension) h94 (fact0 branchAxiom1)
  exact h93
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosNormExtension) := by
  have h95 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension) → (LocallyPathConnectedSpace TopologyByExample.ErdosNormExtension) → (DiscreteTopology TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension := h1
    let : LocallyPathConnectedSpace TopologyByExample.ErdosNormExtension := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.ErdosNormExtension)
  have h92 : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosNormExtension) := propLogic61 (DiscreteTopology TopologyByExample.ErdosNormExtension) (LocallyPathConnectedSpace TopologyByExample.ErdosNormExtension) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension) h95 (fact53 branchAxiom1) (fact50 branchAxiom1)
  exact h92
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h96 : ((LocallyPathConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (LocallyPathConnectedSpace TopologyByExample.ErdosNormExtension) ∧ (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-locally-path-connected» (X := X) (Y := Y) : (LocallyPathConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (LocallyPathConnectedSpace TopologyByExample.ErdosNormExtension) ∧ (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h91 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (LocallyPathConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (LocallyPathConnectedSpace TopologyByExample.ErdosNormExtension) (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h96 (fact54 branchAxiom1)
  exact h91
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ErdosNormExtension) := by
  have h99 : (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ErdosNormExtension) → (LocallyPathConnectedSpace TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ErdosNormExtension := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace TopologyByExample.ErdosNormExtension)
  have h98 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ErdosNormExtension) := propLogic10 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ErdosNormExtension) (LocallyPathConnectedSpace TopologyByExample.ErdosNormExtension) h99 (fact54 branchAxiom1)
  exact h98
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h100 : ((TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ErdosNormExtension) ∧ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-locally-arc-connected» (X := X) (Y := Y) : (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ErdosNormExtension) ∧ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h97 : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ErdosNormExtension) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h100 (fact56 branchAxiom1)
  exact h97
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h102 : (TopologyByExample.BiconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (PreconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := (TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)
    intro h1
    let : TopologyByExample.BiconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := h1
    exact («conditional_rule.biconnected-implies-connected» (X := X) : PreconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h101 : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic10 (TopologyByExample.BiconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (PreconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h102 (fact41 branchAxiom1)
  exact h101
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h104 : (TopologyByExample.HasDispersionPoint ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (TopologyByExample.BiconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := (TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)
    intro h1
    let : TopologyByExample.HasDispersionPoint ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h103 : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic7 (TopologyByExample.BiconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.HasDispersionPoint ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h104 (fact58 branchAxiom1)
  exact h103
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h106 : Nonempty TopologyByExample.ErdosNormExtension := inferInstance
  have h107 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  have h108 : (((TopologyByExample.StronglyConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False)) := by
    clear * - h106 h107
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let : Nonempty TopologyByExample.ErdosNormExtension := h106
    let : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := h107
    exact («conditional_rule.sum-not-strongly-connected» (X := X) (Y := Y) : ((TopologyByExample.StronglyConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False))
  have h105 : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic9 (TopologyByExample.StronglyConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h108
  exact h105
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h112 : (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h111 : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic20 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h112 (fact3 branchAxiom1) (fact7 branchAxiom1)
  exact h111
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h113 : (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h110 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic0 (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h113 (fact61 branchAxiom1)
  exact h110
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h114 : ((TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-totally-path-disconnected» (X := X) (Y := Y) : (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h109 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h114 (fact53 branchAxiom1) (fact62 branchAxiom1)
  exact h109
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h116 : ((TotallyDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension) ∧ (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-totally-disconnected» (X := X) (Y := Y) : (TotallyDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension) ∧ (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h115 : TotallyDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (TotallyDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h116 (fact0 branchAxiom1) (fact61 branchAxiom1)
  exact h115
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace TopologyByExample.ErdosNormExtension) := TopologyByExample.ErdosNormExtension.not_totallySeparatedSpace
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h118 : ((TotallySeparatedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TotallySeparatedSpace TopologyByExample.ErdosNormExtension) ∧ (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TotallySeparatedSpace TopologyByExample.ErdosNormExtension) ∧ (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h117 : ¬(TotallySeparatedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (TotallySeparatedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TotallySeparatedSpace TopologyByExample.ErdosNormExtension) (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h118 (fact65 branchAxiom1)
  exact h117
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) := by
  have h121 : (ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) → (T0Space TopologyByExample.ErdosNormExtension) → (TotallySeparatedSpace TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1 h2
    let : ZeroDimensionalSpace TopologyByExample.ErdosNormExtension := h1
    let : T0Space TopologyByExample.ErdosNormExtension := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace TopologyByExample.ErdosNormExtension)
  have h120 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) := propLogic13 (T0Space TopologyByExample.ErdosNormExtension) (TotallySeparatedSpace TopologyByExample.ErdosNormExtension) (ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) h121 (fact2 branchAxiom1) (fact65 branchAxiom1)
  exact h120
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h122 : ((ZeroDimensionalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) ∧ (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-zero-dimensional» (X := X) (Y := Y) : (ZeroDimensionalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) ∧ (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h119 : ¬(ZeroDimensionalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (ZeroDimensionalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h122 (fact67 branchAxiom1)
  exact h119
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : HereditarilyLindelofSpace TopologyByExample.ErdosNormExtension := by
  have h126 : (SecondCountableTopology TopologyByExample.ErdosNormExtension) → (HereditarilyLindelofSpace TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1
    let : SecondCountableTopology TopologyByExample.ErdosNormExtension := h1
    exact («conditional_rule.second-countable-implies-hereditarily-lindelof» (X := X) : HereditarilyLindelofSpace TopologyByExample.ErdosNormExtension)
  have h125 : HereditarilyLindelofSpace TopologyByExample.ErdosNormExtension := propLogic1 (HereditarilyLindelofSpace TopologyByExample.ErdosNormExtension) (SecondCountableTopology TopologyByExample.ErdosNormExtension) h126 (fact44 branchAxiom1)
  exact h125
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ErdosNormExtension) := by
  have h127 : (HereditarilyLindelofSpace TopologyByExample.ErdosNormExtension) → (TopologyByExample.ScatteredSpace TopologyByExample.ErdosNormExtension) → (Countable TopologyByExample.ErdosNormExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    intro h1 h2
    let : HereditarilyLindelofSpace TopologyByExample.ErdosNormExtension := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.ErdosNormExtension := h2
    exact («conditional_rule.hereditarily-lindelof-scattered-implies-countable» (X := X) : Countable TopologyByExample.ErdosNormExtension)
  have h124 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ErdosNormExtension) := propLogic27 (Countable TopologyByExample.ErdosNormExtension) (HereditarilyLindelofSpace TopologyByExample.ErdosNormExtension) (TopologyByExample.ScatteredSpace TopologyByExample.ErdosNormExtension) h127 (fact69 branchAxiom1) (fact49 branchAxiom1)
  exact h124
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h128 : ((TopologyByExample.ScatteredSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.ErdosNormExtension) ∧ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-scattered» (X := X) (Y := Y) : (TopologyByExample.ScatteredSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.ErdosNormExtension) ∧ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h123 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (TopologyByExample.ScatteredSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.ScatteredSpace TopologyByExample.ErdosNormExtension) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h128 (fact70 branchAxiom1)
  exact h123
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h130 : ((DiscreteTopology ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (DiscreteTopology TopologyByExample.ErdosNormExtension) ∧ (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (DiscreteTopology TopologyByExample.ErdosNormExtension) ∧ (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h129 : ¬(DiscreteTopology ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (DiscreteTopology ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (DiscreteTopology TopologyByExample.ErdosNormExtension) (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) h130 (fact50 branchAxiom1)
  exact h129
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h133 : (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h132 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic10 (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h133 (fact39 branchAxiom1)
  exact h132
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h134 : ((TopologicalSpace.MetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h131 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic15 (TopologicalSpace.MetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h134 (fact73 branchAxiom1)
  exact h131
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h137 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h136 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic10 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h137 (fact73 branchAxiom1)
  exact h136
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h138 : ((TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-completely-metrizable» (X := X) (Y := Y) : (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h135 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic15 (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h138 (fact75 branchAxiom1)
  exact h135
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h140 : ((TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.CountablyMetacompactSpace TopologyByExample.ErdosNormExtension) ∧ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosNormExtension
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-countably-metacompact» (X := X) (Y := Y) : (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.CountablyMetacompactSpace TopologyByExample.ErdosNormExtension) ∧ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h139 : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic15 (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.CountablyMetacompactSpace TopologyByExample.ErdosNormExtension) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h140 (fact37 branchAxiom1)
  exact h139
end conditionalProof3
open conditionalProof3 in
theorem conditionalWitness3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T0Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T1Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T2Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T25Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (RegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (CompletelyRegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (NormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (CompletelyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TotallyDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  ⟨(fact5 branchAxiom1), (fact8 branchAxiom1), (fact12 branchAxiom1), (fact18 branchAxiom1), (fact24 branchAxiom1), (fact25 branchAxiom1), (fact30 branchAxiom1), (fact33 branchAxiom1), (fact36 branchAxiom1), (fact40 branchAxiom1), (fact41 branchAxiom1), (fact42 branchAxiom1), (fact43 branchAxiom1), (fact52 branchAxiom1), (fact55 branchAxiom1), (fact57 branchAxiom1), (fact58 branchAxiom1), (fact59 branchAxiom1), (fact60 branchAxiom1), (fact63 branchAxiom1), (fact64 branchAxiom1), (fact66 branchAxiom1), (fact68 branchAxiom1), (fact71 branchAxiom1), (fact72 branchAxiom1), (fact74 branchAxiom1), (fact76 branchAxiom1), (fact77 branchAxiom1)⟩

namespace conditionalProof26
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
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T1Space TopologyByExample.BernsteinPlane.carrier := by
  have h9 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) → (T1Space TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.totally-path-disconnected-implies-t1» (X := X) : T1Space TopologyByExample.BernsteinPlane.carrier)
  have h8 : T1Space TopologyByExample.BernsteinPlane.carrier := propLogic1 (T1Space TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) h9 (fact3 branchAxiom1)
  exact h8
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier := by
  have h10 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have h11 : (T1Space TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) := by
    clear * - h10
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    let : Nonempty TopologyByExample.BernsteinPlane.carrier := h10
    intro h1
    let : T1Space TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.t1-nonempty-implies-has-closed-point» (X := X) : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier)
  have h7 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier := propLogic1 (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (T1Space TopologyByExample.BernsteinPlane.carrier) h11 (fact4 branchAxiom1)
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
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T0Space TopologyByExample.BernsteinPlane.carrier := by
  have h15 : (T1Space TopologyByExample.BernsteinPlane.carrier) → (T0Space TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : T1Space TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.BernsteinPlane.carrier)
  have h14 : T0Space TopologyByExample.BernsteinPlane.carrier := propLogic1 (T0Space TopologyByExample.BernsteinPlane.carrier) (T1Space TopologyByExample.BernsteinPlane.carrier) h15 (fact4 branchAxiom1)
  exact h14
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := by
  have h16 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space TopologyByExample.BernsteinPlane.carrier) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (T0Space TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-t0» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space TopologyByExample.BernsteinPlane.carrier) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (T0Space TopologyByExample.BernsteinPlane.carrier)))
  have h1 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := propLogic74 (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (T0Space TopologyByExample.BernsteinPlane.carrier) (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h16 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact6 branchAxiom1) (fact7 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := by
  have h18 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T1Space TopologyByExample.BernsteinPlane.carrier) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (T1Space TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-t1» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T1Space TopologyByExample.BernsteinPlane.carrier) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (T1Space TopologyByExample.BernsteinPlane.carrier)))
  have h17 : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := propLogic74 (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space TopologyByExample.BernsteinPlane.carrier) (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h18 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact1 branchAxiom1) (fact4 branchAxiom1)
  exact h17
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T2Space TopologyByExample.BernsteinPlane.carrier := by
  have h21 : (TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier) → (T2Space TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.BernsteinPlane.carrier)
  have h20 : T2Space TopologyByExample.BernsteinPlane.carrier := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier) (T2Space TopologyByExample.BernsteinPlane.carrier) h21 (fact10 branchAxiom1)
  exact h20
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := by
  have h22 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T2Space TopologyByExample.BernsteinPlane.carrier) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (T2Space TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-t2» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T2Space TopologyByExample.BernsteinPlane.carrier) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (T2Space TopologyByExample.BernsteinPlane.carrier)))
  have h19 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := propLogic74 (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (T2Space TopologyByExample.BernsteinPlane.carrier) (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h22 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact0 branchAxiom1) (fact11 branchAxiom1)
  exact h19
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by exact TopologyByExample.GoodManifold.normalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h28 : (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.t1-implies-r0» (X := X) : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h27 : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h28 (fact1 branchAxiom1)
  exact h27
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h29 : (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.normal-r0-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h26 : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic4 (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h29 (fact13 branchAxiom1) (fact14 branchAxiom1)
  exact h26
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h30 : (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : T0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h25 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic6 (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h30 (fact15 branchAxiom1) (fact6 branchAxiom1)
  exact h25
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T25Space (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h31 : (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h24 : T25Space (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h31 (fact16 branchAxiom1)
  exact h24
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier := by
  have h35 : (TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.metrizable-implies-submetrizable» (X := X) : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier)
  have h34 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier) h35 (fact10 branchAxiom1)
  exact h34
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier := by
  have h36 : (TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier)
  have h33 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier := propLogic1 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier) h36 (fact18 branchAxiom1)
  exact h33
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T25Space TopologyByExample.BernsteinPlane.carrier := by
  have h37 : (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier) → (T25Space TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space TopologyByExample.BernsteinPlane.carrier)
  have h32 : T25Space TopologyByExample.BernsteinPlane.carrier := propLogic0 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier) (T25Space TopologyByExample.BernsteinPlane.carrier) h37 (fact19 branchAxiom1)
  exact h32
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := by
  have h38 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T25Space TopologyByExample.BernsteinPlane.carrier) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (T25Space TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-urysohn» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T25Space TopologyByExample.BernsteinPlane.carrier) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (T25Space TopologyByExample.BernsteinPlane.carrier)))
  have h23 : T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := propLogic74 (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (T25Space TopologyByExample.BernsteinPlane.carrier) (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h38 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact17 branchAxiom1) (fact20 branchAxiom1)
  exact h23
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := by
  have h40 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-functionally-hausdorff» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier)))
  have h39 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := propLogic75 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h40 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact16 branchAxiom1) (fact19 branchAxiom1)
  exact h39
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h43 : (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h42 : RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h43 (fact15 branchAxiom1)
  exact h42
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace TopologyByExample.BernsteinPlane.carrier := by
  have h45 : (TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier) → (RegularSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace TopologyByExample.BernsteinPlane.carrier)
  have h44 : RegularSpace TopologyByExample.BernsteinPlane.carrier := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier) (RegularSpace TopologyByExample.BernsteinPlane.carrier) h45 (fact10 branchAxiom1)
  exact h44
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := by
  have h46 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace TopologyByExample.BernsteinPlane.carrier) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (RegularSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace TopologyByExample.BernsteinPlane.carrier) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (RegularSpace TopologyByExample.BernsteinPlane.carrier)))
  have h41 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := propLogic74 (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (RegularSpace TopologyByExample.BernsteinPlane.carrier) (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h46 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact23 branchAxiom1) (fact24 branchAxiom1)
  exact h41
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ParacompactSpace TopologyByExample.BernsteinPlane.carrier := by
  have h51 : (TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier) → (ParacompactSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.metrizable-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.BernsteinPlane.carrier)
  have h50 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier) (ParacompactSpace TopologyByExample.BernsteinPlane.carrier) h51 (fact10 branchAxiom1)
  exact h50
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace TopologyByExample.BernsteinPlane.carrier := by
  have h52 : (ParacompactSpace TopologyByExample.BernsteinPlane.carrier) → (T2Space TopologyByExample.BernsteinPlane.carrier) → (NormalSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1 h2
    let : ParacompactSpace TopologyByExample.BernsteinPlane.carrier := h1
    let : T2Space TopologyByExample.BernsteinPlane.carrier := h2
    exact («conditional_rule.paracompact-t2-implies-normal» (X := X) : NormalSpace TopologyByExample.BernsteinPlane.carrier)
  have h49 : NormalSpace TopologyByExample.BernsteinPlane.carrier := propLogic4 (NormalSpace TopologyByExample.BernsteinPlane.carrier) (ParacompactSpace TopologyByExample.BernsteinPlane.carrier) (T2Space TopologyByExample.BernsteinPlane.carrier) h52 (fact26 branchAxiom1) (fact11 branchAxiom1)
  exact h49
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : R0Space TopologyByExample.BernsteinPlane.carrier := by
  have h54 : (T1Space TopologyByExample.BernsteinPlane.carrier) → (R0Space TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : T1Space TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.t1-implies-r0» (X := X) : R0Space TopologyByExample.BernsteinPlane.carrier)
  have h53 : R0Space TopologyByExample.BernsteinPlane.carrier := propLogic1 (R0Space TopologyByExample.BernsteinPlane.carrier) (T1Space TopologyByExample.BernsteinPlane.carrier) h54 (fact4 branchAxiom1)
  exact h53
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier := by
  have h55 : (NormalSpace TopologyByExample.BernsteinPlane.carrier) → (R0Space TopologyByExample.BernsteinPlane.carrier) → (CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1 h2
    let : NormalSpace TopologyByExample.BernsteinPlane.carrier := h1
    let : R0Space TopologyByExample.BernsteinPlane.carrier := h2
    exact («conditional_rule.normal-r0-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier)
  have h48 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier := propLogic4 (CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier) (NormalSpace TopologyByExample.BernsteinPlane.carrier) (R0Space TopologyByExample.BernsteinPlane.carrier) h55 (fact27 branchAxiom1) (fact28 branchAxiom1)
  exact h48
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := by
  have h56 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-completely-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier)))
  have h47 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := propLogic75 (CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier) (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h56 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact15 branchAxiom1) (fact29 branchAxiom1)
  exact h47
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := by
  have h58 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace TopologyByExample.BernsteinPlane.carrier) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (NormalSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace TopologyByExample.BernsteinPlane.carrier) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (NormalSpace TopologyByExample.BernsteinPlane.carrier)))
  have h57 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := propLogic74 (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (NormalSpace TopologyByExample.BernsteinPlane.carrier) (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h58 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact13 branchAxiom1) (fact27 branchAxiom1)
  exact h57
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by exact TopologyByExample.GoodManifold.not_completelyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := by
  have h60 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-completely-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier)))
  have h59 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := propLogic78 (CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier) (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h60 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact32 branchAxiom1)
  exact h59
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h63 : (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h62 : ¬(PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic7 (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h63 (fact32 branchAxiom1)
  exact h62
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := by
  have h64 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-perfectly-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier)))
  have h61 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := propLogic77 (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier) (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h64 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact34 branchAxiom1)
  exact h61
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h68 : (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h67 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h68 (fact36 branchAxiom1)
  exact h67
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h69 : (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h66 : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h69 (fact37 branchAxiom1)
  exact h66
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := by
  have h70 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace TopologyByExample.BernsteinPlane.carrier) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (PreconnectedSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace TopologyByExample.BernsteinPlane.carrier) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (PreconnectedSpace TopologyByExample.BernsteinPlane.carrier)))
  have h65 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := propLogic75 (PreconnectedSpace TopologyByExample.BernsteinPlane.carrier) (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h70 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact38 branchAxiom1) (fact39 branchAxiom1)
  exact h65
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) := by
  have h76 : (CompactSpace TopologyByExample.BernsteinPlane.carrier) → (SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : CompactSpace TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.compact-implies-sigma-compact» (X := X) : SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier)
  have h75 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) := propLogic10 (CompactSpace TopologyByExample.BernsteinPlane.carrier) (SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) h76 (fact41 branchAxiom1)
  exact h75
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(Finite TopologyByExample.BernsteinPlane.carrier) := by
  have h77 : (Finite TopologyByExample.BernsteinPlane.carrier) → (CompactSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : Finite TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.finite-implies-compact» (X := X) : CompactSpace TopologyByExample.BernsteinPlane.carrier)
  have h74 : ¬(Finite TopologyByExample.BernsteinPlane.carrier) := propLogic7 (CompactSpace TopologyByExample.BernsteinPlane.carrier) (Finite TopologyByExample.BernsteinPlane.carrier) h77 (fact42 branchAxiom1)
  exact h74
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) := by
  have h78 : (Subsingleton TopologyByExample.BernsteinPlane.carrier) → (Finite TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : Subsingleton TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite TopologyByExample.BernsteinPlane.carrier)
  have h73 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) := propLogic7 (Finite TopologyByExample.BernsteinPlane.carrier) (Subsingleton TopologyByExample.BernsteinPlane.carrier) h78 (fact43 branchAxiom1)
  exact h73
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) := by
  have h79 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) → (Subsingleton TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier := h2
    exact («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.BernsteinPlane.carrier)
  have h72 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) := propLogic24 (TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) (Subsingleton TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) h79 (fact3 branchAxiom1) (fact44 branchAxiom1)
  exact h72
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := by
  have h80 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier)))
  have h71 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := propLogic70 (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h80 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact45 branchAxiom1)
  exact h71
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) := by
  have h83 : (TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier)
  have h82 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) := propLogic10 (TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) h83 (fact45 branchAxiom1)
  exact h82
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := by
  have h84 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier)))
  have h81 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := propLogic73 (TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h84 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact47 branchAxiom1)
  exact h81
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h88 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h87 : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h88 (fact49 branchAxiom1)
  exact h87
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h89 : (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h86 : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h89 (fact50 branchAxiom1)
  exact h86
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := by
  have h90 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-locally-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier)))
  have h85 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := propLogic74 (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier) (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h90 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact51 branchAxiom1) (fact52 branchAxiom1)
  exact h85
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LindelofSpace TopologyByExample.BernsteinPlane.carrier := by
  have h96 : (SecondCountableTopology TopologyByExample.BernsteinPlane.carrier) → (LindelofSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.second-countable-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.BernsteinPlane.carrier)
  have h95 : LindelofSpace TopologyByExample.BernsteinPlane.carrier := propLogic1 (LindelofSpace TopologyByExample.BernsteinPlane.carrier) (SecondCountableTopology TopologyByExample.BernsteinPlane.carrier) h96 (fact54 branchAxiom1)
  exact h95
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) := by
  have h97 : (LindelofSpace TopologyByExample.BernsteinPlane.carrier) → (WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) → (SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1 h2
    let : LindelofSpace TopologyByExample.BernsteinPlane.carrier := h1
    let : WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier := h2
    exact («conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := X) : SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier)
  have h94 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) := propLogic17 (LindelofSpace TopologyByExample.BernsteinPlane.carrier) (SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) (WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) h97 (fact55 branchAxiom1) (fact41 branchAxiom1)
  exact h94
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) := by
  have h98 : (DiscreteTopology TopologyByExample.BernsteinPlane.carrier) → (WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : DiscreteTopology TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.discrete-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier)
  have h93 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) := propLogic10 (DiscreteTopology TopologyByExample.BernsteinPlane.carrier) (WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) h98 (fact56 branchAxiom1)
  exact h93
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) := by
  have h99 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) → (LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) → (DiscreteTopology TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := h1
    let : LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.BernsteinPlane.carrier)
  have h92 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) := propLogic61 (DiscreteTopology TopologyByExample.BernsteinPlane.carrier) (LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) h99 (fact3 branchAxiom1) (fact57 branchAxiom1)
  exact h92
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := by
  have h100 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-locally-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier)))
  have h91 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := propLogic70 (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h100 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact58 branchAxiom1)
  exact h91
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) := by
  have h103 : (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) → (LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier)
  have h102 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) := propLogic10 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) (LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) h103 (fact58 branchAxiom1)
  exact h102
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := by
  have h104 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-locally-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier)))
  have h101 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := propLogic70 (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h104 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact60 branchAxiom1)
  exact h101
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.BernsteinPlane.carrier) := by
  have h108 : (TopologyByExample.BiconnectedSpace TopologyByExample.BernsteinPlane.carrier) → (T2Space TopologyByExample.BernsteinPlane.carrier) → (LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier) → (Subsingleton TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1 h2 h3
    let : TopologyByExample.BiconnectedSpace TopologyByExample.BernsteinPlane.carrier := h1
    let : T2Space TopologyByExample.BernsteinPlane.carrier := h2
    let : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := h3
    exact («conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.BernsteinPlane.carrier)
  have h107 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.BernsteinPlane.carrier) := propLogic89 (TopologyByExample.BiconnectedSpace TopologyByExample.BernsteinPlane.carrier) (LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier) (Subsingleton TopologyByExample.BernsteinPlane.carrier) (T2Space TopologyByExample.BernsteinPlane.carrier) h108 (fact11 branchAxiom1) (fact52 branchAxiom1) (fact44 branchAxiom1)
  exact h107
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BernsteinPlane.carrier) := by
  have h109 : (TopologyByExample.HasDispersionPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.BiconnectedSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : TopologyByExample.HasDispersionPoint TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace TopologyByExample.BernsteinPlane.carrier)
  have h106 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BernsteinPlane.carrier) := propLogic7 (TopologyByExample.BiconnectedSpace TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasDispersionPoint TopologyByExample.BernsteinPlane.carrier) h109 (fact62 branchAxiom1)
  exact h106
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := by
  have h110 : Nontrivial (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
  have h111 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.HasDispersionPoint TopologyByExample.BernsteinPlane.carrier))) := by
    clear * - h110
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    let : Nontrivial (TopologyByExample.GoodManifold.Space branchAxiom1) := h110
    exact («conditional_rule.wedge-not-biconnected-right» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.HasDispersionPoint TopologyByExample.BernsteinPlane.carrier)))
  have h105 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := propLogic76 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (PreconnectedSpace TopologyByExample.BernsteinPlane.carrier) (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasDispersionPoint TopologyByExample.BernsteinPlane.carrier) h111 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact38 branchAxiom1) (fact39 branchAxiom1) (fact63 branchAxiom1)
  exact h105
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := by
  have h113 : (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))
  have h112 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := propLogic7 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) h113 (fact64 branchAxiom1)
  exact h112
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) := by
  have h118 : (IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) → (CompactSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : IndiscreteTopology TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.indiscrete-implies-compact» (X := X) : CompactSpace TopologyByExample.BernsteinPlane.carrier)
  have h117 : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) := propLogic7 (CompactSpace TopologyByExample.BernsteinPlane.carrier) (IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) h118 (fact42 branchAxiom1)
  exact h117
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.BernsteinPlane.carrier) := by
  have h119 : (TopologyByExample.UltraconnectedSpace TopologyByExample.BernsteinPlane.carrier) → (R0Space TopologyByExample.BernsteinPlane.carrier) → (IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1 h2
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.BernsteinPlane.carrier := h1
    let : R0Space TopologyByExample.BernsteinPlane.carrier := h2
    exact («conditional_rule.ultraconnected-r0-implies-indiscrete» (X := X) : IndiscreteTopology TopologyByExample.BernsteinPlane.carrier)
  have h116 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.BernsteinPlane.carrier) := propLogic35 (IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) (R0Space TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.UltraconnectedSpace TopologyByExample.BernsteinPlane.carrier) h119 (fact28 branchAxiom1) (fact66 branchAxiom1)
  exact h116
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier) := by
  have h120 : (NormalSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.UltraconnectedSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1 h2
    let : NormalSpace TopologyByExample.BernsteinPlane.carrier := h1
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier := h2
    exact («conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace TopologyByExample.BernsteinPlane.carrier)
  have h115 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier) := propLogic25 (NormalSpace TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.UltraconnectedSpace TopologyByExample.BernsteinPlane.carrier) h120 (fact27 branchAxiom1) (fact67 branchAxiom1)
  exact h115
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := by
  have h121 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-strongly-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier)))
  have h114 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := propLogic70 (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h121 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact68 branchAxiom1)
  exact h114
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h126 : (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h125 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h126 (fact34 branchAxiom1)
  exact h125
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h127 : (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h124 : ¬(DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h127 (fact70 branchAxiom1)
  exact h124
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h128 : (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h123 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic35 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h128 (fact50 branchAxiom1) (fact71 branchAxiom1)
  exact h123
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := by
  have h129 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-totally-path-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier)))
  have h122 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := propLogic77 (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h129 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact72 branchAxiom1)
  exact h122
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) := by
  have h132 : (PreconnectedSpace TopologyByExample.BernsteinPlane.carrier) → (TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) → (DiscreteTopology TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := h1
    let : TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.BernsteinPlane.carrier)
  have h131 : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) := propLogic17 (PreconnectedSpace TopologyByExample.BernsteinPlane.carrier) (DiscreteTopology TopologyByExample.BernsteinPlane.carrier) (TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) h132 (fact39 branchAxiom1) (fact57 branchAxiom1)
  exact h131
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := by
  have h133 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-totally-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier)))
  have h130 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := propLogic70 (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h133 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact74 branchAxiom1)
  exact h130
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) := by
  have h136 : (TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) → (TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier)
  have h135 : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) := propLogic7 (TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) (TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) h136 (fact74 branchAxiom1)
  exact h135
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := by
  have h137 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-totally-separated» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier)))
  have h134 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := propLogic70 (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h137 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact76 branchAxiom1)
  exact h134
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) := by
  have h140 : (PreconnectedSpace TopologyByExample.BernsteinPlane.carrier) → (ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) → (IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := h1
    let : ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier := h2
    exact («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := X) : IndiscreteTopology TopologyByExample.BernsteinPlane.carrier)
  have h139 : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) := propLogic17 (PreconnectedSpace TopologyByExample.BernsteinPlane.carrier) (IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) (ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) h140 (fact39 branchAxiom1) (fact66 branchAxiom1)
  exact h139
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := by
  have h141 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-zero-dimensional» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier)))
  have h138 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := propLogic70 (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h141 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact78 branchAxiom1)
  exact h138
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : HereditarilyLindelofSpace TopologyByExample.BernsteinPlane.carrier := by
  have h145 : (SecondCountableTopology TopologyByExample.BernsteinPlane.carrier) → (HereditarilyLindelofSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.second-countable-implies-hereditarily-lindelof» (X := X) : HereditarilyLindelofSpace TopologyByExample.BernsteinPlane.carrier)
  have h144 : HereditarilyLindelofSpace TopologyByExample.BernsteinPlane.carrier := propLogic1 (HereditarilyLindelofSpace TopologyByExample.BernsteinPlane.carrier) (SecondCountableTopology TopologyByExample.BernsteinPlane.carrier) h145 (fact54 branchAxiom1)
  exact h144
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(Countable TopologyByExample.BernsteinPlane.carrier) := by
  have h147 : (Countable TopologyByExample.BernsteinPlane.carrier) → (SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : Countable TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.countable-implies-sigma-compact» (X := X) : SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier)
  have h146 : ¬(Countable TopologyByExample.BernsteinPlane.carrier) := propLogic10 (Countable TopologyByExample.BernsteinPlane.carrier) (SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) h147 (fact41 branchAxiom1)
  exact h146
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) := by
  have h148 : (HereditarilyLindelofSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) → (Countable TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1 h2
    let : HereditarilyLindelofSpace TopologyByExample.BernsteinPlane.carrier := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier := h2
    exact («conditional_rule.hereditarily-lindelof-scattered-implies-countable» (X := X) : Countable TopologyByExample.BernsteinPlane.carrier)
  have h143 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) := propLogic27 (Countable TopologyByExample.BernsteinPlane.carrier) (HereditarilyLindelofSpace TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) h148 (fact80 branchAxiom1) (fact81 branchAxiom1)
  exact h143
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := by
  have h149 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-scattered» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier)))
  have h142 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := propLogic70 (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h149 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact82 branchAxiom1)
  exact h142
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := by
  have h151 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology TopologyByExample.BernsteinPlane.carrier) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (DiscreteTopology TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-discrete» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology TopologyByExample.BernsteinPlane.carrier) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (DiscreteTopology TopologyByExample.BernsteinPlane.carrier)))
  have h150 : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := propLogic73 (DiscreteTopology TopologyByExample.BernsteinPlane.carrier) (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h151 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact57 branchAxiom1)
  exact h150
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := by
  have h153 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier)))
  have h152 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := propLogic77 (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier) (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h153 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact70 branchAxiom1)
  exact h152
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(BaireSpace TopologyByExample.BernsteinPlane.carrier) := by
  have h157 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have h158 : (BaireSpace TopologyByExample.BernsteinPlane.carrier) → (¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := by
    clear * - h157
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    let : Nonempty TopologyByExample.BernsteinPlane.carrier := h157
    intro h1
    let : BaireSpace TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.baire-nonempty-implies-second-category» (X := X) : ¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier))
  have h156 : ¬(BaireSpace TopologyByExample.BernsteinPlane.carrier) := propLogic10 (BaireSpace TopologyByExample.BernsteinPlane.carrier) (¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) h158 (fact86 branchAxiom1)
  exact h156
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BernsteinPlane.carrier) := by
  have h159 : (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BernsteinPlane.carrier) → (BaireSpace TopologyByExample.BernsteinPlane.carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.BernsteinPlane.carrier
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BernsteinPlane.carrier := h1
    exact («conditional_rule.completely-metrizable-implies-baire» (X := X) : BaireSpace TopologyByExample.BernsteinPlane.carrier)
  have h155 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BernsteinPlane.carrier) := propLogic7 (BaireSpace TopologyByExample.BernsteinPlane.carrier) (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BernsteinPlane.carrier) h159 (fact87 branchAxiom1)
  exact h155
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := by
  have h160 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BernsteinPlane.carrier) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-completely-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BernsteinPlane.carrier) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BernsteinPlane.carrier)))
  have h154 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := propLogic73 (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BernsteinPlane.carrier) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h160 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact88 branchAxiom1)
  exact h154
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by exact TopologyByExample.GoodManifold.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := by
  have h162 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinPlane.carrier))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.BernsteinPlane.carrier
    exact («conditional_rule.wedge-countably-metacompact» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinPlane.carrier)))
  have h161 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) := propLogic78 (TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h162 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact90 branchAxiom1)
  exact h161
end conditionalProof26
open conditionalProof26 in
theorem conditionalWitness26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) ∧ (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) ∧ (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) ∧ (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) ∧ (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) ∧ (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) ∧ (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.BernsteinPlane.carrier)))) :=
  ⟨(fact8 branchAxiom1), (fact9 branchAxiom1), (fact12 branchAxiom1), (fact21 branchAxiom1), (fact22 branchAxiom1), (fact25 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1), (fact33 branchAxiom1), (fact35 branchAxiom1), (fact40 branchAxiom1), (fact46 branchAxiom1), (fact48 branchAxiom1), (fact53 branchAxiom1), (fact59 branchAxiom1), (fact61 branchAxiom1), (fact64 branchAxiom1), (fact65 branchAxiom1), (fact69 branchAxiom1), (fact73 branchAxiom1), (fact75 branchAxiom1), (fact77 branchAxiom1), (fact79 branchAxiom1), (fact83 branchAxiom1), (fact84 branchAxiom1), (fact85 branchAxiom1), (fact89 branchAxiom1), (fact91 branchAxiom1)⟩

namespace conditionalProof40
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
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom := by
  have h8 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  have h9 : (CompactSpace TopologyByExample.IntegerBroom) → (T0Space TopologyByExample.IntegerBroom) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) := by
    clear * - h8
    let X : Type _ := TopologyByExample.IntegerBroom
    let : Nonempty TopologyByExample.IntegerBroom := h8
    intro h1 h2
    let : CompactSpace TopologyByExample.IntegerBroom := h1
    let : T0Space TopologyByExample.IntegerBroom := h2
    exact («conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := X) : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom)
  have h7 : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom := propLogic6 (CompactSpace TopologyByExample.IntegerBroom) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (T0Space TopologyByExample.IntegerBroom) h9 (fact3 branchAxiom1) (fact4 branchAxiom1)
  exact h7
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h11 : (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h10 : T0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h11 (fact1 branchAxiom1)
  exact h10
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)) := by
  have h12 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space TopologyByExample.IntegerBroom) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (T0Space TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-t0» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space TopologyByExample.IntegerBroom) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (T0Space TopologyByExample.IntegerBroom)))
  have h1 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)) := propLogic41 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T0Space TopologyByExample.IntegerBroom) h12 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact6 branchAxiom1) (fact4 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace TopologyByExample.IntegerBroom := by
  have h16 : (TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom) → (NormalSpace TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := h1
    exact («conditional_rule.ultraconnected-implies-normal» (X := X) : NormalSpace TopologyByExample.IntegerBroom)
  have h15 : NormalSpace TopologyByExample.IntegerBroom := propLogic1 (NormalSpace TopologyByExample.IntegerBroom) (TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom) h16 (fact9 branchAxiom1)
  exact h15
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) := by
  have h18 : (PerfectlyNormalSpace TopologyByExample.IntegerBroom) → (CompletelyNormalSpace TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    let : PerfectlyNormalSpace TopologyByExample.IntegerBroom := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.IntegerBroom)
  have h17 : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) := propLogic7 (CompletelyNormalSpace TopologyByExample.IntegerBroom) (PerfectlyNormalSpace TopologyByExample.IntegerBroom) h18 (fact11 branchAxiom1)
  exact h17
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T1Space TopologyByExample.IntegerBroom) := by
  have h19 : (Countable TopologyByExample.IntegerBroom) → (T1Space TopologyByExample.IntegerBroom) → (NormalSpace TopologyByExample.IntegerBroom) → (PerfectlyNormalSpace TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1 h2 h3
    let : Countable TopologyByExample.IntegerBroom := h1
    let : T1Space TopologyByExample.IntegerBroom := h2
    let : NormalSpace TopologyByExample.IntegerBroom := h3
    exact («conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.IntegerBroom)
  have h14 : ¬(T1Space TopologyByExample.IntegerBroom) := propLogic90 (Countable TopologyByExample.IntegerBroom) (NormalSpace TopologyByExample.IntegerBroom) (PerfectlyNormalSpace TopologyByExample.IntegerBroom) (T1Space TopologyByExample.IntegerBroom) h19 (fact8 branchAxiom1) (fact10 branchAxiom1) (fact12 branchAxiom1)
  exact h14
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h20 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T1Space TopologyByExample.IntegerBroom) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (T1Space TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-t1» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T1Space TopologyByExample.IntegerBroom) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (T1Space TopologyByExample.IntegerBroom)))
  have h13 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space TopologyByExample.IntegerBroom) h20 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact13 branchAxiom1)
  exact h13
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom := by
  have h24 : (CompactSpace TopologyByExample.IntegerBroom) → (WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    let : CompactSpace TopologyByExample.IntegerBroom := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom)
  have h23 : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom := propLogic0 (CompactSpace TopologyByExample.IntegerBroom) (WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom) h24 (fact3 branchAxiom1)
  exact h23
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(RegularSpace TopologyByExample.IntegerBroom) := by
  have h26 : (RegularSpace TopologyByExample.IntegerBroom) → (TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    let : RegularSpace TopologyByExample.IntegerBroom := h1
    exact («conditional_rule.regular-implies-semiregular» (X := X) : TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom)
  have h25 : ¬(RegularSpace TopologyByExample.IntegerBroom) := propLogic10 (RegularSpace TopologyByExample.IntegerBroom) (TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) h26 (fact16 branchAxiom1)
  exact h25
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T2Space TopologyByExample.IntegerBroom) := by
  have h27 : (T2Space TopologyByExample.IntegerBroom) → (WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom) → (RegularSpace TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1 h2
    let : T2Space TopologyByExample.IntegerBroom := h1
    let : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom := h2
    exact («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := X) : RegularSpace TopologyByExample.IntegerBroom)
  have h22 : ¬(T2Space TopologyByExample.IntegerBroom) := propLogic12 (RegularSpace TopologyByExample.IntegerBroom) (T2Space TopologyByExample.IntegerBroom) (WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom) h27 (fact15 branchAxiom1) (fact17 branchAxiom1)
  exact h22
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h28 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T2Space TopologyByExample.IntegerBroom) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (T2Space TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-t2» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T2Space TopologyByExample.IntegerBroom) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (T2Space TopologyByExample.IntegerBroom)))
  have h21 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T2Space TopologyByExample.IntegerBroom) h28 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact18 branchAxiom1)
  exact h21
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T25Space TopologyByExample.IntegerBroom) := by
  have h31 : (T25Space TopologyByExample.IntegerBroom) → (T2Space TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    let : T25Space TopologyByExample.IntegerBroom := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space TopologyByExample.IntegerBroom)
  have h30 : ¬(T25Space TopologyByExample.IntegerBroom) := propLogic7 (T2Space TopologyByExample.IntegerBroom) (T25Space TopologyByExample.IntegerBroom) h31 (fact18 branchAxiom1)
  exact h30
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h32 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T25Space TopologyByExample.IntegerBroom) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (T25Space TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-urysohn» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T25Space TopologyByExample.IntegerBroom) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (T25Space TopologyByExample.IntegerBroom)))
  have h29 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T25Space TopologyByExample.IntegerBroom) h32 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact20 branchAxiom1)
  exact h29
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom := by
  have h36 : (TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := h1
    exact («conditional_rule.ultraconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom)
  have h35 : TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom := propLogic1 (TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom) (TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom) h36 (fact9 branchAxiom1)
  exact h35
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_biconnected
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(Subsingleton TopologyByExample.IntegerBroom) := by
  have h38 : (Subsingleton TopologyByExample.IntegerBroom) → (TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    let : Subsingleton TopologyByExample.IntegerBroom := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom)
  have h37 : ¬(Subsingleton TopologyByExample.IntegerBroom) := propLogic7 (TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) (Subsingleton TopologyByExample.IntegerBroom) h38 (fact23 branchAxiom1)
  exact h37
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IntegerBroom) := by
  have h39 : (TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IntegerBroom) → (Subsingleton TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom := h1
    let : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IntegerBroom := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.IntegerBroom)
  have h34 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IntegerBroom) := propLogic16 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IntegerBroom) (TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom) (Subsingleton TopologyByExample.IntegerBroom) h39 (fact22 branchAxiom1) (fact24 branchAxiom1)
  exact h34
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h40 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IntegerBroom) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-functionally-hausdorff» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IntegerBroom) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IntegerBroom)))
  have h33 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic39 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IntegerBroom) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) h40 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact25 branchAxiom1)
  exact h33
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h42 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace TopologyByExample.IntegerBroom) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (RegularSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace TopologyByExample.IntegerBroom) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (RegularSpace TopologyByExample.IntegerBroom)))
  have h41 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (RegularSpace TopologyByExample.IntegerBroom) h42 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact17 branchAxiom1)
  exact h41
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) := by
  have h45 : (CompletelyRegularSpace TopologyByExample.IntegerBroom) → (RegularSpace TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    let : CompletelyRegularSpace TopologyByExample.IntegerBroom := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace TopologyByExample.IntegerBroom)
  have h44 : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) := propLogic10 (CompletelyRegularSpace TopologyByExample.IntegerBroom) (RegularSpace TopologyByExample.IntegerBroom) h45 (fact17 branchAxiom1)
  exact h44
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h46 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace TopologyByExample.IntegerBroom) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (CompletelyRegularSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-completely-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace TopologyByExample.IntegerBroom) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (CompletelyRegularSpace TopologyByExample.IntegerBroom)))
  have h43 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic39 (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (CompletelyRegularSpace TopologyByExample.IntegerBroom) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) h46 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact28 branchAxiom1)
  exact h43
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by exact TopologyByExample.GoodManifold.normalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)) := by
  have h48 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace TopologyByExample.IntegerBroom) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (NormalSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace TopologyByExample.IntegerBroom) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (NormalSpace TopologyByExample.IntegerBroom)))
  have h47 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)) := propLogic41 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (NormalSpace TopologyByExample.IntegerBroom) h48 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact30 branchAxiom1) (fact10 branchAxiom1)
  exact h47
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by exact TopologyByExample.GoodManifold.not_completelyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h50 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace TopologyByExample.IntegerBroom) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (CompletelyNormalSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-completely-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace TopologyByExample.IntegerBroom) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (CompletelyNormalSpace TopologyByExample.IntegerBroom)))
  have h49 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic44 (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (CompletelyNormalSpace TopologyByExample.IntegerBroom) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) h50 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact32 branchAxiom1)
  exact h49
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h53 : (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h52 : ¬(PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic7 (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h53 (fact32 branchAxiom1)
  exact h52
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h54 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace TopologyByExample.IntegerBroom) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (PerfectlyNormalSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-perfectly-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace TopologyByExample.IntegerBroom) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (PerfectlyNormalSpace TopologyByExample.IntegerBroom)))
  have h51 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace TopologyByExample.IntegerBroom) h54 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact34 branchAxiom1)
  exact h51
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h58 : (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h57 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h58 (fact36 branchAxiom1)
  exact h57
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h59 : (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h56 : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h59 (fact37 branchAxiom1)
  exact h56
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom := by
  have h62 : (TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom)
  have h61 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom := propLogic1 (TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom) (TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom) h62 (fact9 branchAxiom1)
  exact h61
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace TopologyByExample.IntegerBroom := by
  have h63 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom) → (PreconnectedSpace TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.IntegerBroom)
  have h60 : PreconnectedSpace TopologyByExample.IntegerBroom := propLogic1 (PreconnectedSpace TopologyByExample.IntegerBroom) (TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom) h63 (fact39 branchAxiom1)
  exact h60
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)) := by
  have h64 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace TopologyByExample.IntegerBroom) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (PreconnectedSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace TopologyByExample.IntegerBroom) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (PreconnectedSpace TopologyByExample.IntegerBroom)))
  have h55 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)) := propLogic43 (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PreconnectedSpace TopologyByExample.IntegerBroom) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) h64 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact38 branchAxiom1) (fact40 branchAxiom1)
  exact h55
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)) := by
  have h66 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom)))
  have h65 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)) := propLogic41 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom) h66 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact37 branchAxiom1) (fact39 branchAxiom1)
  exact h65
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) := by
  have h69 : (Countable TopologyByExample.IntegerBroom) → (TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) → (Subsingleton TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1 h2
    let : Countable TopologyByExample.IntegerBroom := h1
    let : TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom := h2
    exact («conditional_rule.countable-arc-connected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.IntegerBroom)
  have h68 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) := propLogic16 (TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) (Countable TopologyByExample.IntegerBroom) (Subsingleton TopologyByExample.IntegerBroom) h69 (fact8 branchAxiom1) (fact24 branchAxiom1)
  exact h68
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h70 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom)))
  have h67 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic39 (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) h70 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact43 branchAxiom1)
  exact h67
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h72 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace TopologyByExample.IntegerBroom) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (LocallyConnectedSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-locally-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace TopologyByExample.IntegerBroom) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (LocallyConnectedSpace TopologyByExample.IntegerBroom)))
  have h71 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyConnectedSpace TopologyByExample.IntegerBroom) h72 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact45 branchAxiom1)
  exact h71
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(LocallyPathConnectedSpace TopologyByExample.IntegerBroom) := by
  have h75 : (LocallyPathConnectedSpace TopologyByExample.IntegerBroom) → (LocallyConnectedSpace TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    let : LocallyPathConnectedSpace TopologyByExample.IntegerBroom := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.IntegerBroom)
  have h74 : ¬(LocallyPathConnectedSpace TopologyByExample.IntegerBroom) := propLogic7 (LocallyConnectedSpace TopologyByExample.IntegerBroom) (LocallyPathConnectedSpace TopologyByExample.IntegerBroom) h75 (fact45 branchAxiom1)
  exact h74
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h76 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace TopologyByExample.IntegerBroom) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (LocallyPathConnectedSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-locally-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace TopologyByExample.IntegerBroom) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (LocallyPathConnectedSpace TopologyByExample.IntegerBroom)))
  have h73 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace TopologyByExample.IntegerBroom) h76 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact47 branchAxiom1)
  exact h73
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IntegerBroom) := by
  have h79 : (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IntegerBroom) → (LocallyPathConnectedSpace TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IntegerBroom := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace TopologyByExample.IntegerBroom)
  have h78 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IntegerBroom) := propLogic10 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IntegerBroom) (LocallyPathConnectedSpace TopologyByExample.IntegerBroom) h79 (fact47 branchAxiom1)
  exact h78
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h80 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IntegerBroom) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-locally-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IntegerBroom) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IntegerBroom)))
  have h77 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IntegerBroom) h80 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact49 branchAxiom1)
  exact h77
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntegerBroom) := by
  have h83 : (TopologyByExample.HasDispersionPoint TopologyByExample.IntegerBroom) → (TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    let : TopologyByExample.HasDispersionPoint TopologyByExample.IntegerBroom := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom)
  have h82 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntegerBroom) := propLogic7 (TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) (TopologyByExample.HasDispersionPoint TopologyByExample.IntegerBroom) h83 (fact23 branchAxiom1)
  exact h82
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h84 : Nontrivial (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
  have h85 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace TopologyByExample.IntegerBroom) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.HasDispersionPoint TopologyByExample.IntegerBroom))) := by
    clear * - h84
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    let : Nontrivial (TopologyByExample.GoodManifold.Space branchAxiom1) := h84
    exact («conditional_rule.wedge-not-biconnected-right» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace TopologyByExample.IntegerBroom) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.HasDispersionPoint TopologyByExample.IntegerBroom)))
  have h81 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic49 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PreconnectedSpace TopologyByExample.IntegerBroom) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (TopologyByExample.HasDispersionPoint TopologyByExample.IntegerBroom) h85 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact38 branchAxiom1) (fact40 branchAxiom1) (fact51 branchAxiom1)
  exact h81
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h87 : (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))
  have h86 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic7 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) h87 (fact52 branchAxiom1)
  exact h86
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h92 : (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.t1-implies-r0» (X := X) : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h91 : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h92 (fact1 branchAxiom1)
  exact h91
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h94 : (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.indiscrete-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h93 : ¬(IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h94 (fact34 branchAxiom1)
  exact h93
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h95 : (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.ultraconnected-r0-implies-indiscrete» (X := X) : IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h90 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic35 (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h95 (fact54 branchAxiom1) (fact55 branchAxiom1)
  exact h90
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h96 : (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h89 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic25 (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h96 (fact30 branchAxiom1) (fact56 branchAxiom1)
  exact h89
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h97 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-strongly-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom)))
  have h88 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom) h97 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact57 branchAxiom1)
  exact h88
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h101 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h100 : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h101 (fact59 branchAxiom1)
  exact h100
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h104 : (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h103 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h104 (fact34 branchAxiom1)
  exact h103
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h105 : (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h102 : ¬(DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h105 (fact61 branchAxiom1)
  exact h102
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h106 : (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h99 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic35 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h106 (fact60 branchAxiom1) (fact62 branchAxiom1)
  exact h99
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h107 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntegerBroom) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-totally-path-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntegerBroom) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntegerBroom)))
  have h98 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntegerBroom) h107 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact63 branchAxiom1)
  exact h98
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h110 : (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h109 : ¬(TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic17 (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h110 (fact38 branchAxiom1) (fact62 branchAxiom1)
  exact h109
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h111 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace TopologyByExample.IntegerBroom) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TotallyDisconnectedSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-totally-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace TopologyByExample.IntegerBroom) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TotallyDisconnectedSpace TopologyByExample.IntegerBroom)))
  have h108 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallyDisconnectedSpace TopologyByExample.IntegerBroom) h111 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact65 branchAxiom1)
  exact h108
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h114 : (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h113 : ¬(TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic7 (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h114 (fact65 branchAxiom1)
  exact h113
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h115 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallySeparatedSpace TopologyByExample.IntegerBroom) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TotallySeparatedSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-totally-separated» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallySeparatedSpace TopologyByExample.IntegerBroom) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TotallySeparatedSpace TopologyByExample.IntegerBroom)))
  have h112 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallySeparatedSpace TopologyByExample.IntegerBroom) h115 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact67 branchAxiom1)
  exact h112
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h119 : (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h118 : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h119 (fact60 branchAxiom1)
  exact h118
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h120 : (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h117 : ¬(ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic17 (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h120 (fact69 branchAxiom1) (fact34 branchAxiom1)
  exact h117
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h121 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace TopologyByExample.IntegerBroom) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (ZeroDimensionalSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-zero-dimensional» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace TopologyByExample.IntegerBroom) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (ZeroDimensionalSpace TopologyByExample.IntegerBroom)))
  have h116 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (ZeroDimensionalSpace TopologyByExample.IntegerBroom) h121 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact70 branchAxiom1)
  exact h116
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h124 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h123 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic27 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h124 (fact59 branchAxiom1) (fact62 branchAxiom1)
  exact h123
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h125 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace TopologyByExample.IntegerBroom) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.ScatteredSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-scattered» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace TopologyByExample.IntegerBroom) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.ScatteredSpace TopologyByExample.IntegerBroom)))
  have h122 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ScatteredSpace TopologyByExample.IntegerBroom) h125 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact72 branchAxiom1)
  exact h122
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h127 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology TopologyByExample.IntegerBroom) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (DiscreteTopology TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-discrete» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology TopologyByExample.IntegerBroom) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (DiscreteTopology TopologyByExample.IntegerBroom)))
  have h126 : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic44 (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (DiscreteTopology TopologyByExample.IntegerBroom) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) h127 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact62 branchAxiom1)
  exact h126
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h129 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace TopologyByExample.IntegerBroom) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologicalSpace.MetrizableSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace TopologyByExample.IntegerBroom) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologicalSpace.MetrizableSpace TopologyByExample.IntegerBroom)))
  have h128 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace TopologyByExample.IntegerBroom) h129 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact61 branchAxiom1)
  exact h128
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h132 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h131 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h132 (fact61 branchAxiom1)
  exact h131
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h133 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntegerBroom) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-completely-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntegerBroom) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntegerBroom)))
  have h130 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic44 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntegerBroom) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) h133 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact76 branchAxiom1)
  exact h130
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by exact TopologyByExample.GoodManifold.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := by
  have h135 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IntegerBroom
    exact («conditional_rule.wedge-countably-metacompact» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom)))
  have h134 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) := propLogic44 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom) h135 (fact2 branchAxiom1) (fact5 branchAxiom1) (fact78 branchAxiom1)
  exact h134
end conditionalProof40
open conditionalProof40 in
theorem conditionalWitness40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) ∧ (¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IntegerBroom)))) :=
  ⟨(fact7 branchAxiom1), (fact14 branchAxiom1), (fact19 branchAxiom1), (fact21 branchAxiom1), (fact26 branchAxiom1), (fact27 branchAxiom1), (fact29 branchAxiom1), (fact31 branchAxiom1), (fact33 branchAxiom1), (fact35 branchAxiom1), (fact41 branchAxiom1), (fact42 branchAxiom1), (fact44 branchAxiom1), (fact46 branchAxiom1), (fact48 branchAxiom1), (fact50 branchAxiom1), (fact52 branchAxiom1), (fact53 branchAxiom1), (fact58 branchAxiom1), (fact64 branchAxiom1), (fact66 branchAxiom1), (fact68 branchAxiom1), (fact71 branchAxiom1), (fact73 branchAxiom1), (fact74 branchAxiom1), (fact75 branchAxiom1), (fact77 branchAxiom1), (fact79 branchAxiom1)⟩

namespace conditionalProof43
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
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) := by
  have h8 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := CofiniteTopology ℕ
    exact («conditional_rule.open-extension-has-closed-point» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h7 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) := propLogic36 (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h8
  exact h7
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h10 : (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h9 : T0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h10 (fact1 branchAxiom1)
  exact h9
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T1Space (CofiniteTopology ℕ) := by
  have h13 : T1Space (CofiniteTopology ℕ) := (by
    let X := ℕ
    exact (inferInstance))
  exact h13
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T0Space (CofiniteTopology ℕ) := by
  have h14 : (T1Space (CofiniteTopology ℕ)) → (T0Space (CofiniteTopology ℕ)) := by
    clear * -
    let X : Type _ := CofiniteTopology ℕ
    intro h1
    let : T1Space (CofiniteTopology ℕ) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (CofiniteTopology ℕ))
  have h12 : T0Space (CofiniteTopology ℕ) := propLogic1 (T0Space (CofiniteTopology ℕ)) (T1Space (CofiniteTopology ℕ)) h14 (fact5 branchAxiom1)
  exact h12
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) := by
  have h15 : ((T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ↔ (T0Space (CofiniteTopology ℕ))) := by
    clear * -
    let X : Type _ := CofiniteTopology ℕ
    exact («conditional_rule.open-extension-t0» (X := X) : (T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ↔ (T0Space (CofiniteTopology ℕ)))
  have h11 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) := propLogic50 (T0Space (CofiniteTopology ℕ)) (T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h15 (fact6 branchAxiom1)
  exact h11
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := by
  have h16 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-t0» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h1 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := propLogic41 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h16 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact4 branchAxiom1) (fact7 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := by
  have h20 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h20
  have h19 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h20
    exact (inferInstance))
  have h21 : (((T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → False)) := by
    clear * - h19
    let X : Type _ := CofiniteTopology ℕ
    let : Nonempty (CofiniteTopology ℕ) := h19
    exact («conditional_rule.open-extension-not-t1» (X := X) : ((T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → False))
  have h18 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := propLogic9 (T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h21
  exact h18
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h22 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-t1» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h17 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h22 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact9 branchAxiom1)
  exact h17
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := by
  have h26 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h26
  have h25 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h26
    exact (inferInstance))
  have h27 : (((T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → False)) := by
    clear * - h25
    let X : Type _ := CofiniteTopology ℕ
    let : Nonempty (CofiniteTopology ℕ) := h25
    exact («conditional_rule.open-extension-not-t2» (X := X) : ((T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → False))
  have h24 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := propLogic9 (T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h27
  exact h24
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h28 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-t2» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h23 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h28 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact11 branchAxiom1)
  exact h23
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := by
  have h32 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h32
  have h31 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h32
    exact (inferInstance))
  have h33 : (((T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → False)) := by
    clear * - h31
    let X : Type _ := CofiniteTopology ℕ
    let : Nonempty (CofiniteTopology ℕ) := h31
    exact («conditional_rule.open-extension-not-urysohn» (X := X) : ((T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → False))
  have h30 : ¬(T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := propLogic9 (T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h33
  exact h30
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h34 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-urysohn» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h29 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h34 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact13 branchAxiom1)
  exact h29
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := by
  have h38 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h38
  have h37 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h38
    exact (inferInstance))
  have h39 : (((TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → False)) := by
    clear * - h37
    let X : Type _ := CofiniteTopology ℕ
    let : Nonempty (CofiniteTopology ℕ) := h37
    exact («conditional_rule.open-extension-not-functionally-hausdorff» (X := X) : ((TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → False))
  have h36 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := propLogic9 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h39
  exact h36
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h40 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-functionally-hausdorff» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h35 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic39 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h40 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact15 branchAxiom1)
  exact h35
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := by
  have h44 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h44
  have h43 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h44
    exact (inferInstance))
  have h45 : (((RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → False)) := by
    clear * - h43
    let X : Type _ := CofiniteTopology ℕ
    let : Nonempty (CofiniteTopology ℕ) := h43
    exact («conditional_rule.open-extension-not-regular» (X := X) : ((RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → False))
  have h42 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := propLogic9 (RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h45
  exact h42
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h46 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h41 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h46 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact17 branchAxiom1)
  exact h41
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := by
  have h50 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h50
  have h49 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h50
    exact (inferInstance))
  have h51 : (((CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → False)) := by
    clear * - h49
    let X : Type _ := CofiniteTopology ℕ
    let : Nonempty (CofiniteTopology ℕ) := h49
    exact («conditional_rule.open-extension-not-completely-regular» (X := X) : ((CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → False))
  have h48 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := propLogic9 (CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h51
  exact h48
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h52 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-completely-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h47 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic39 (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h52 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact19 branchAxiom1)
  exact h47
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by exact TopologyByExample.GoodManifold.normalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) := by
  have h55 : (((NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := CofiniteTopology ℕ
    exact («conditional_rule.open-extension-normal» (X := X) : ((NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h54 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) := propLogic36 (NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h55
  exact h54
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := by
  have h56 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h53 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := propLogic41 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h56 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact21 branchAxiom1) (fact22 branchAxiom1)
  exact h53
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by exact TopologyByExample.GoodManifold.not_completelyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h58 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-completely-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h57 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic44 (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h58 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact24 branchAxiom1)
  exact h57
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h61 : (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h60 : ¬(PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic7 (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h61 (fact24 branchAxiom1)
  exact h60
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h62 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-perfectly-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h59 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h62 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact26 branchAxiom1)
  exact h59
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h66 : (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h65 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h66 (fact28 branchAxiom1)
  exact h65
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h67 : (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h64 : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h67 (fact29 branchAxiom1)
  exact h64
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) := by
  have h69 : (((PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := CofiniteTopology ℕ
    exact («conditional_rule.open-extension-connected» (X := X) : ((PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h68 : PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) := propLogic36 (PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h69
  exact h68
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := by
  have h70 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h63 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := propLogic43 (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h70 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact30 branchAxiom1) (fact31 branchAxiom1)
  exact h63
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) := by
  have h73 : (((TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := CofiniteTopology ℕ
    exact («conditional_rule.open-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h72 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) := propLogic36 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h73
  exact h72
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := by
  have h74 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h71 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := propLogic41 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h74 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact29 branchAxiom1) (fact33 branchAxiom1)
  exact h71
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : Countable (CofiniteTopology ℕ) := by
  have h79 : Countable ℕ := inferInstance
  let : Countable ℕ := h79
  have h78 : Countable (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_countable := h79
    exact (TopologyByExample.CofiniteTopology.countable))
  exact h78
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) := by
  have h80 : ((Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ↔ (Countable (CofiniteTopology ℕ))) := by
    clear * -
    let X : Type _ := CofiniteTopology ℕ
    exact («conditional_rule.open-extension-countable» (X := X) : (Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ↔ (Countable (CofiniteTopology ℕ)))
  have h77 : Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) := propLogic50 (Countable (CofiniteTopology ℕ)) (Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h80 (fact35 branchAxiom1)
  exact h77
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := by
  have h84 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h84
  have h83 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h84
    exact (inferInstance))
  have h85 : (((DiscreteTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → False)) := by
    clear * - h83
    let X : Type _ := CofiniteTopology ℕ
    let : Nonempty (CofiniteTopology ℕ) := h83
    exact («conditional_rule.open-extension-not-discrete» (X := X) : ((DiscreteTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → False))
  have h82 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := propLogic9 (DiscreteTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h85
  exact h82
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(Subsingleton (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := by
  have h86 : (Subsingleton (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (DiscreteTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    intro h1
    let : Subsingleton (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) := h1
    exact («conditional_rule.subsingleton-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))
  have h81 : ¬(Subsingleton (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := propLogic7 (DiscreteTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (Subsingleton (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h86 (fact37 branchAxiom1)
  exact h81
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := by
  have h87 : (Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (Subsingleton (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    intro h1 h2
    let : Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) := h1
    let : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) := h2
    exact («conditional_rule.countable-arc-connected-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))
  have h76 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := propLogic16 (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (Subsingleton (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h87 (fact36 branchAxiom1) (fact38 branchAxiom1)
  exact h76
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h88 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h75 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic39 (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h88 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact39 branchAxiom1)
  exact h75
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h92 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h91 : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h92 (fact41 branchAxiom1)
  exact h91
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h93 : (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h90 : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h93 (fact42 branchAxiom1)
  exact h90
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (CofiniteTopology ℕ) := by
  have h95 : LocallyConnectedSpace (CofiniteTopology ℕ) := (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
  exact h95
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) := by
  have h96 : ((LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ↔ (LocallyConnectedSpace (CofiniteTopology ℕ))) := by
    clear * -
    let X : Type _ := CofiniteTopology ℕ
    exact («conditional_rule.open-extension-locally-connected» (X := X) : (LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ↔ (LocallyConnectedSpace (CofiniteTopology ℕ)))
  have h94 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) := propLogic50 (LocallyConnectedSpace (CofiniteTopology ℕ)) (LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h96 (fact44 branchAxiom1)
  exact h94
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := by
  have h97 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-locally-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h89 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := propLogic41 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h97 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact43 branchAxiom1) (fact45 branchAxiom1)
  exact h89
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (CofiniteTopology ℕ) := by
  have h102 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h102
  have h101 : PreconnectedSpace (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h102
    exact (inferInstance))
  exact h101
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) := by
  have h104 : Countable ℕ := inferInstance
  let : Countable ℕ := h104
  have h105 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h105
  have h103 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) := (by
    let X := ℕ
    let h_countable := h104
    let h_infinite := h105
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
  exact h103
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) := by
  have h106 : (PreconnectedSpace (CofiniteTopology ℕ)) → (LocallyPathConnectedSpace (CofiniteTopology ℕ)) → (TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) := by
    clear * -
    let X : Type _ := CofiniteTopology ℕ
    intro h1 h2
    let : PreconnectedSpace (CofiniteTopology ℕ) := h1
    let : LocallyPathConnectedSpace (CofiniteTopology ℕ) := h2
    exact («conditional_rule.connected-locally-path-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ))
  have h100 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) := propLogic25 (PreconnectedSpace (CofiniteTopology ℕ)) (LocallyPathConnectedSpace (CofiniteTopology ℕ)) (TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) h106 (fact47 branchAxiom1) (fact48 branchAxiom1)
  exact h100
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := by
  have h107 : ((LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ↔ (LocallyPathConnectedSpace (CofiniteTopology ℕ))) := by
    clear * -
    let X : Type _ := CofiniteTopology ℕ
    exact («conditional_rule.open-extension-locally-path-connected» (X := X) : (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ↔ (LocallyPathConnectedSpace (CofiniteTopology ℕ)))
  have h99 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := propLogic56 (LocallyPathConnectedSpace (CofiniteTopology ℕ)) (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h107 (fact49 branchAxiom1)
  exact h99
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h108 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-locally-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h98 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h108 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact50 branchAxiom1)
  exact h98
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℕ)) := by
  have h112 : (TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℕ)) → (LocallyPathConnectedSpace (CofiniteTopology ℕ)) := by
    clear * -
    let X : Type _ := CofiniteTopology ℕ
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℕ) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (CofiniteTopology ℕ))
  have h111 : ¬(TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℕ)) := propLogic10 (TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℕ)) (LocallyPathConnectedSpace (CofiniteTopology ℕ)) h112 (fact49 branchAxiom1)
  exact h111
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := by
  have h113 : (((TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℕ)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ ((TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℕ))) ∧ ((TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := CofiniteTopology ℕ
    exact («conditional_rule.open-extension-locally-arc-connected» (X := X) : ((TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℕ)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ ((TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℕ))) ∧ ((TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h110 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := propLogic57 (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℕ)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h113 (fact52 branchAxiom1)
  exact h110
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h114 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-locally-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h109 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h114 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact53 branchAxiom1)
  exact h109
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℕ)) := by
  have h120 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h120
  have h119 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℕ)) := (by
    let X := ℕ
    let h_infinite := h120
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
  exact h119
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(Subsingleton (CofiniteTopology ℕ)) := by
  have h121 : (Subsingleton (CofiniteTopology ℕ)) → (TopologyByExample.BiconnectedSpace (CofiniteTopology ℕ)) := by
    clear * -
    let X : Type _ := CofiniteTopology ℕ
    intro h1
    let : Subsingleton (CofiniteTopology ℕ) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (CofiniteTopology ℕ))
  have h118 : ¬(Subsingleton (CofiniteTopology ℕ)) := propLogic7 (TopologyByExample.BiconnectedSpace (CofiniteTopology ℕ)) (Subsingleton (CofiniteTopology ℕ)) h121 (fact55 branchAxiom1)
  exact h118
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) := by
  have h122 : (PreconnectedSpace (CofiniteTopology ℕ)) → (TotallyDisconnectedSpace (CofiniteTopology ℕ)) → (Subsingleton (CofiniteTopology ℕ)) := by
    clear * -
    let X : Type _ := CofiniteTopology ℕ
    intro h1 h2
    let : PreconnectedSpace (CofiniteTopology ℕ) := h1
    let : TotallyDisconnectedSpace (CofiniteTopology ℕ) := h2
    exact («conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := X) : Subsingleton (CofiniteTopology ℕ))
  have h117 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) := propLogic17 (PreconnectedSpace (CofiniteTopology ℕ)) (Subsingleton (CofiniteTopology ℕ)) (TotallyDisconnectedSpace (CofiniteTopology ℕ)) h122 (fact47 branchAxiom1) (fact56 branchAxiom1)
  exact h117
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := by
  have h123 : (((TotallyDisconnectedSpace (CofiniteTopology ℕ)) → (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ ((TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TotallyDisconnectedSpace (CofiniteTopology ℕ)))) := by
    clear * -
    let X : Type _ := CofiniteTopology ℕ
    exact («conditional_rule.open-extension-dispersion-point» (X := X) : ((TotallyDisconnectedSpace (CofiniteTopology ℕ)) → (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ ((TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TotallyDisconnectedSpace (CofiniteTopology ℕ))))
  have h116 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := propLogic58 (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TotallyDisconnectedSpace (CofiniteTopology ℕ)) h123 (fact57 branchAxiom1)
  exact h116
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h124 : Nontrivial (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
  have h125 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * - h124
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    let : Nontrivial (TopologyByExample.GoodManifold.Space branchAxiom1) := h124
    exact («conditional_rule.wedge-not-biconnected-right» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h115 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic49 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h125 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact30 branchAxiom1) (fact31 branchAxiom1) (fact58 branchAxiom1)
  exact h115
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h127 : (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
  have h126 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic7 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) h127 (fact59 branchAxiom1)
  exact h126
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h132 : (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.t1-implies-r0» (X := X) : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h131 : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h132 (fact1 branchAxiom1)
  exact h131
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h134 : (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.indiscrete-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h133 : ¬(IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h134 (fact26 branchAxiom1)
  exact h133
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h135 : (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.ultraconnected-r0-implies-indiscrete» (X := X) : IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h130 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic35 (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h135 (fact61 branchAxiom1) (fact62 branchAxiom1)
  exact h130
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h136 : (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h129 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic25 (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h136 (fact21 branchAxiom1) (fact63 branchAxiom1)
  exact h129
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h137 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-strongly-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h128 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h137 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact64 branchAxiom1)
  exact h128
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h142 : (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h141 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h142 (fact26 branchAxiom1)
  exact h141
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h143 : (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h140 : ¬(DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h143 (fact66 branchAxiom1)
  exact h140
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h144 : (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h139 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic35 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h144 (fact42 branchAxiom1) (fact67 branchAxiom1)
  exact h139
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h145 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-totally-path-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h138 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h145 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact68 branchAxiom1)
  exact h138
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h148 : (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h147 : ¬(TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic17 (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h148 (fact30 branchAxiom1) (fact67 branchAxiom1)
  exact h147
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h149 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-totally-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h146 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h149 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact70 branchAxiom1)
  exact h146
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h152 : (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h151 : ¬(TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic7 (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h152 (fact70 branchAxiom1)
  exact h151
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h153 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-totally-separated» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h150 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h153 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact72 branchAxiom1)
  exact h150
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h156 : (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h155 : ¬(ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic17 (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h156 (fact43 branchAxiom1) (fact26 branchAxiom1)
  exact h155
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h157 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-zero-dimensional» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h154 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h157 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact74 branchAxiom1)
  exact h154
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h160 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h159 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic27 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h160 (fact41 branchAxiom1) (fact67 branchAxiom1)
  exact h159
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h161 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-scattered» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h158 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h161 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact76 branchAxiom1)
  exact h158
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h163 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (DiscreteTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-discrete» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (DiscreteTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h162 : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic44 (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (DiscreteTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h163 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact67 branchAxiom1)
  exact h162
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h165 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h164 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h165 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact66 branchAxiom1)
  exact h164
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h168 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h167 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h168 (fact66 branchAxiom1)
  exact h167
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h169 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-completely-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h166 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic44 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h169 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact80 branchAxiom1)
  exact h166
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by exact TopologyByExample.GoodManifold.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := by
  have h171 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
    exact («conditional_rule.wedge-countably-metacompact» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
  have h170 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := propLogic44 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) h171 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact82 branchAxiom1)
  exact h170
end conditionalProof43
open conditionalProof43 in
theorem conditionalWitness43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  ⟨(fact8 branchAxiom1), (fact10 branchAxiom1), (fact12 branchAxiom1), (fact14 branchAxiom1), (fact16 branchAxiom1), (fact18 branchAxiom1), (fact20 branchAxiom1), (fact23 branchAxiom1), (fact25 branchAxiom1), (fact27 branchAxiom1), (fact32 branchAxiom1), (fact34 branchAxiom1), (fact40 branchAxiom1), (fact46 branchAxiom1), (fact51 branchAxiom1), (fact54 branchAxiom1), (fact59 branchAxiom1), (fact60 branchAxiom1), (fact65 branchAxiom1), (fact69 branchAxiom1), (fact71 branchAxiom1), (fact73 branchAxiom1), (fact75 branchAxiom1), (fact77 branchAxiom1), (fact78 branchAxiom1), (fact79 branchAxiom1), (fact81 branchAxiom1), (fact83 branchAxiom1)⟩

end TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCovering03
