/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib
public meta import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCoveringCore
public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.Axioms.ClubGuessingStar
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Spaces.GoodManifoldConstruction
public import TopologyByExample.Spaces.GoodManifoldProperties
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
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
# Conditional witness shard 05 for `connectedness-separation-covering`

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

namespace TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCovering05
open TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCoveringCore

namespace conditionalProof13
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  have h4 : (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1
    let : T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
  have h3 : T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic1 (T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h4 (fact0 branchAxiom1)
  exact h3
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  have h5 : (T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
  have h2 : T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic1 (T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h5 (fact1 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h6 : (((T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (T0Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ ((T0Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    exact («conditional_rule.uniform-cone-t0» (X := X) : ((T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (T0Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ ((T0Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))
  have h1 : T0Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic92 (T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T0Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h6 (fact2 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h8 : (((T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (T1Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ ((T1Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    exact («conditional_rule.uniform-cone-t1» (X := X) : ((T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (T1Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ ((T1Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))
  have h7 : T1Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic92 (T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T1Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h8 (fact1 branchAxiom1)
  exact h7
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h10 : (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (T2Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1
    let : T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    exact («conditional_rule.uniform-cone-t2» (X := X) : T2Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))
  have h9 : T2Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic0 (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h10 (fact0 branchAxiom1)
  exact h9
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  have h15 : (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1
    let : CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
  have h14 : WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic0 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h15 (fact6 branchAxiom1)
  exact h14
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  have h16 : (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1 h2
    let : T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    let : WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h2
    exact («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := X) : RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
  have h13 : RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic4 (RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h16 (fact0 branchAxiom1) (fact7 branchAxiom1)
  exact h13
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  have h17 : (T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1 h2
    let : T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    let : RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h2
    exact («conditional_rule.t0-regular-implies-urysohn» (X := X) : T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
  have h12 : T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic5 (RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h17 (fact2 branchAxiom1) (fact8 branchAxiom1)
  exact h12
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h18 : (((T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (T25Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ ((T25Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    exact («conditional_rule.uniform-cone-urysohn» (X := X) : ((T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (T25Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ ((T25Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))
  have h11 : T25Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic92 (T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T25Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h18 (fact9 branchAxiom1)
  exact h11
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  have h23 : (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1 h2
    let : CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    let : T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h2
    exact («conditional_rule.compact-hausdorff-implies-realcompact» (X := X) : TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
  have h22 : TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic6 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h23 (fact6 branchAxiom1) (fact0 branchAxiom1)
  exact h22
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  have h24 : (TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1
    let : TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    exact («conditional_rule.realcompact-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
  have h21 : CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic1 (CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h24 (fact11 branchAxiom1)
  exact h21
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  have h25 : (CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    let : T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
  have h20 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic6 (CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h25 (fact12 branchAxiom1) (fact2 branchAxiom1)
  exact h20
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h26 : (((TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ ((TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    exact («conditional_rule.uniform-cone-functionally-hausdorff» (X := X) : ((TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ ((TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))
  have h19 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic92 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h26 (fact13 branchAxiom1)
  exact h19
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h28 : (RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (RegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1
    let : RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    exact («conditional_rule.uniform-cone-regular» (X := X) : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))
  have h27 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic0 (RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (RegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h28 (fact8 branchAxiom1)
  exact h27
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h30 : (((CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ ((CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    exact («conditional_rule.uniform-cone-completely-regular» (X := X) : ((CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ ((CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))
  have h29 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic92 (CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h30 (fact12 branchAxiom1)
  exact h29
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h33 : Nonempty (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
  have h34 : (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
    clear * - h33
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    let : Nonempty (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h33
    intro h1
    let : CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    exact («conditional_rule.uniform-cone-compact» (X := X) : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))
  have h32 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic0 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h34 (fact6 branchAxiom1)
  exact h32
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h35 : (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (T2Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (NormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)
    intro h1 h2
    let : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := h1
    let : T2Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := h2
    exact («conditional_rule.compact-t2-implies-normal» (X := X) : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))
  have h31 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic6 (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (NormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (T2Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h35 (fact17 branchAxiom1) (fact5 branchAxiom1)
  exact h31
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h38 : Nonempty (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
  have h39 : (((CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))) := by
    clear * - h38
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    let : Nonempty (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h38
    exact («conditional_rule.uniform-cone-perfectly-normal-compact» (X := X) : ((CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))))
  have h37 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic93 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h39 (fact6 branchAxiom1) (fact0 branchAxiom1) (fact19 branchAxiom1)
  exact h37
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h40 : (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))
  have h36 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic1 (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h40 (fact20 branchAxiom1)
  exact h36
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h43 : (((TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    exact («conditional_rule.uniform-cone-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))))
  have h42 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic36 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h43
  exact h42
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h44 : (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))
  have h41 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic1 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h44 (fact22 branchAxiom1)
  exact h41
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h46 : (((TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    exact («conditional_rule.uniform-cone-arc-connected-unconditional» (X := X) : ((TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))))
  have h45 : TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic36 (TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h46
  exact h45
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h48 : (LocallyConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1
    let : LocallyConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    exact («conditional_rule.uniform-cone-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))
  have h47 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic0 (LocallyConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h48 (fact25 branchAxiom1)
  exact h47
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  have h54 : (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1
    let : CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    exact («conditional_rule.compact-implies-countably-compact» (X := X) : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
  have h53 : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic0 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h54 (fact6 branchAxiom1)
  exact h53
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by exact TopologyByExample.SuslinProductCone.interval_not_separable branchAxiom1
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h56 : (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1
    let : SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    exact («conditional_rule.second-countable-implies-separable» (X := X) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
  have h55 : ¬(SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic10 (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h56 (fact29 branchAxiom1)
  exact h55
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h57 : (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1 h2
    let : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    let : TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h2
    exact («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := X) : SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
  have h52 : ¬(TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic17 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h57 (fact28 branchAxiom1) (fact30 branchAxiom1)
  exact h52
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h58 : (DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-sigma-locally-finite-base» (X := X) : TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
  have h51 : ¬(DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic10 (DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h58 (fact31 branchAxiom1)
  exact h51
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h59 : (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
  have h50 : ¬(LocallyPathConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic61 (DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h59 (fact27 branchAxiom1) (fact32 branchAxiom1)
  exact h50
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
  have h60 : (((LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (LocallyPathConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    exact («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := X) : ((LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (LocallyPathConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))
  have h49 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := propLogic88 (LocallyPathConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h60 (fact33 branchAxiom1)
  exact h49
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
  have h62 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))
  have h61 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := propLogic10 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h62 (fact34 branchAxiom1)
  exact h61
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
  have h64 : Nonempty (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
  have h65 : (((TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → False)) := by
    clear * - h64
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    let : Nonempty (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h64
    exact («conditional_rule.uniform-cone-not-biconnected» (X := X) : ((TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → False))
  have h63 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := propLogic9 (TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h65
  exact h63
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
  have h67 : (TopologyByExample.HasDispersionPoint (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))
  have h66 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := propLogic7 (TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (TopologyByExample.HasDispersionPoint (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h67 (fact36 branchAxiom1)
  exact h66
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
  have h69 : Nonempty (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
  have h70 : (((TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → False)) := by
    clear * - h69
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    let : Nonempty (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h69
    exact («conditional_rule.uniform-cone-not-strongly-connected» (X := X) : ((TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → False))
  have h68 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := propLogic9 (TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h70
  exact h68
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Subsingleton (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
  have h73 : (Subsingleton (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)
    intro h1
    let : Subsingleton (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))
  have h72 : ¬(Subsingleton (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := propLogic7 (TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (Subsingleton (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h73 (fact36 branchAxiom1)
  exact h72
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
  have h74 : (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (Subsingleton (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := h2
    exact («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))
  have h71 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := propLogic13 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (Subsingleton (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h74 (fact22 branchAxiom1) (fact39 branchAxiom1)
  exact h71
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h79 : (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := X) : TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
  have h78 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic10 (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h79 (fact31 branchAxiom1)
  exact h78
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
  have h80 : (((TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    exact («conditional_rule.uniform-cone-metrizable-reflection» (X := X) : ((TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))
  have h77 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := propLogic88 (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h80 (fact41 branchAxiom1)
  exact h77
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
  have h81 : (DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)
    intro h1
    let : DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))
  have h76 : ¬(DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := propLogic10 (DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h81 (fact42 branchAxiom1)
  exact h76
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
  have h82 : (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))
  have h75 : ¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := propLogic17 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h82 (fact23 branchAxiom1) (fact43 branchAxiom1)
  exact h75
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
  have h84 : (TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))
  have h83 : ¬(TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := propLogic7 (TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h84 (fact44 branchAxiom1)
  exact h83
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
  have h86 : (LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := h1
    let : ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))
  have h85 : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := propLogic17 (LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h86 (fact26 branchAxiom1) (fact34 branchAxiom1)
  exact h85
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
  have h88 : (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := h2
    exact («conditional_rule.path-connected-scattered-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))
  have h87 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := propLogic25 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h88 (fact22 branchAxiom1) (fact38 branchAxiom1)
  exact h87
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h91 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
  have h90 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic10 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h91 (fact41 branchAxiom1)
  exact h90
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := by
  have h92 : (((TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    exact («conditional_rule.uniform-cone-completely-metrizable-reflection» (X := X) : ((TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))
  have h89 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) := propLogic88 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h92 (fact48 branchAxiom1)
  exact h89
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  have h96 : (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
  have h95 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic1 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h96 (fact19 branchAxiom1)
  exact h95
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  have h97 : (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    intro h1
    let : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h1
    exact («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
  have h94 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic1 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h97 (fact50 branchAxiom1)
  exact h94
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
  have h98 : (((TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ ((TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
    exact («conditional_rule.uniform-cone-countably-metacompact» (X := X) : ((TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ ((TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))
  have h93 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := propLogic92 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) h98 (fact51 branchAxiom1)
  exact h93
end conditionalProof13
open conditionalProof13 in
theorem conditionalWitness13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (T0Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (T1Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (T2Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (T25Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (RegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (NormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  ⟨(fact3 branchAxiom1), (fact4 branchAxiom1), (fact5 branchAxiom1), (fact10 branchAxiom1), (fact14 branchAxiom1), (fact15 branchAxiom1), (fact16 branchAxiom1), (fact18 branchAxiom1), (fact21 branchAxiom1), (fact20 branchAxiom1), (fact23 branchAxiom1), (fact22 branchAxiom1), (fact24 branchAxiom1), (fact26 branchAxiom1), (fact34 branchAxiom1), (fact35 branchAxiom1), (fact36 branchAxiom1), (fact37 branchAxiom1), (fact38 branchAxiom1), (fact40 branchAxiom1), (fact44 branchAxiom1), (fact45 branchAxiom1), (fact46 branchAxiom1), (fact47 branchAxiom1), (fact43 branchAxiom1), (fact42 branchAxiom1), (fact49 branchAxiom1), (fact52 branchAxiom1)⟩

namespace conditionalProof21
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
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h5 : (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h2 : T0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h5 (fact1 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.RealcompactSpace ℝ := inferInstance
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T2Space ℝ := by
  have h10 : (TopologyByExample.RealcompactSpace ℝ) → (T2Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.RealcompactSpace ℝ := h1
    exact («conditional_rule.realcompact-implies-hausdorff» (X := X) : T2Space ℝ)
  have h9 : T2Space ℝ := propLogic0 (TopologyByExample.RealcompactSpace ℝ) (T2Space ℝ) h10 (fact3 branchAxiom1)
  exact h9
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T1Space ℝ := by
  have h11 : (T2Space ℝ) → (T1Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : T2Space ℝ := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space ℝ)
  have h8 : T1Space ℝ := propLogic1 (T1Space ℝ) (T2Space ℝ) h11 (fact4 branchAxiom1)
  exact h8
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T0Space ℝ := by
  have h12 : (T1Space ℝ) → (T0Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : T1Space ℝ := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space ℝ)
  have h7 : T0Space ℝ := propLogic1 (T0Space ℝ) (T1Space ℝ) h12 (fact5 branchAxiom1)
  exact h7
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T0Space (ℝ × ℝ) := by
  have h13 : (T0Space ℝ) → (T0Space ℝ) → (T0Space (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : T0Space ℝ := h1
    let : T0Space ℝ := h2
    exact («conditional_rule.product-t0.forward» (X := X) (Y := Y) : T0Space (ℝ × ℝ))
  have h6 : T0Space (ℝ × ℝ) := propLogic2 (T0Space ℝ) (T0Space (ℝ × ℝ)) h13 (fact6 branchAxiom1) (fact6 branchAxiom1)
  exact h6
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T0Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := by
  have h14 : ((T0Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (T0Space (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (T0Space (ℝ × ℝ)))
  have h1 : T0Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := propLogic3 (T0Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T0Space (ℝ × ℝ)) h14 (fact2 branchAxiom1) (fact7 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T1Space (ℝ × ℝ) := by
  have h17 : (T1Space ℝ) → (T1Space ℝ) → (T1Space (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : T1Space ℝ := h1
    let : T1Space ℝ := h2
    exact («conditional_rule.product-t1.forward» (X := X) (Y := Y) : T1Space (ℝ × ℝ))
  have h16 : T1Space (ℝ × ℝ) := propLogic2 (T1Space ℝ) (T1Space (ℝ × ℝ)) h17 (fact5 branchAxiom1) (fact5 branchAxiom1)
  exact h16
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T1Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := by
  have h18 : ((T1Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (T1Space (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (T1Space (ℝ × ℝ)))
  have h15 : T1Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := propLogic3 (T1Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (ℝ × ℝ)) h18 (fact1 branchAxiom1) (fact9 branchAxiom1)
  exact h15
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T2Space (ℝ × ℝ) := by
  have h21 : (T2Space ℝ) → (T2Space ℝ) → (T2Space (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : T2Space ℝ := h1
    let : T2Space ℝ := h2
    exact («conditional_rule.product-t2.forward» (X := X) (Y := Y) : T2Space (ℝ × ℝ))
  have h20 : T2Space (ℝ × ℝ) := propLogic2 (T2Space ℝ) (T2Space (ℝ × ℝ)) h21 (fact4 branchAxiom1) (fact4 branchAxiom1)
  exact h20
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T2Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := by
  have h22 : ((T2Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (T2Space (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (T2Space (ℝ × ℝ)))
  have h19 : T2Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := propLogic3 (T2Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T2Space (ℝ × ℝ)) h22 (fact0 branchAxiom1) (fact11 branchAxiom1)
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
  have h25 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic6 (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h30 (fact15 branchAxiom1) (fact2 branchAxiom1)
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
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologicalSpace.MetrizableSpace ℝ := by
  have h37 : (TopologicalSpace.IsCompletelyMetrizableSpace ℝ) → (TopologicalSpace.MetrizableSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace ℝ)
  have h36 : TopologicalSpace.MetrizableSpace ℝ := propLogic0 (TopologicalSpace.IsCompletelyMetrizableSpace ℝ) (TopologicalSpace.MetrizableSpace ℝ) h37 (fact18 branchAxiom1)
  exact h36
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.SubmetrizableSpace ℝ := by
  have h38 : (TopologicalSpace.MetrizableSpace ℝ) → (TopologyByExample.SubmetrizableSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℝ := h1
    exact («conditional_rule.metrizable-implies-submetrizable» (X := X) : TopologyByExample.SubmetrizableSpace ℝ)
  have h35 : TopologyByExample.SubmetrizableSpace ℝ := propLogic0 (TopologicalSpace.MetrizableSpace ℝ) (TopologyByExample.SubmetrizableSpace ℝ) h38 (fact19 branchAxiom1)
  exact h35
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.FunctionallyHausdorffSpace ℝ := by
  have h39 : (TopologyByExample.SubmetrizableSpace ℝ) → (TopologyByExample.FunctionallyHausdorffSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.SubmetrizableSpace ℝ := h1
    exact («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace ℝ)
  have h34 : TopologyByExample.FunctionallyHausdorffSpace ℝ := propLogic1 (TopologyByExample.FunctionallyHausdorffSpace ℝ) (TopologyByExample.SubmetrizableSpace ℝ) h39 (fact20 branchAxiom1)
  exact h34
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T25Space ℝ := by
  have h40 : (TopologyByExample.FunctionallyHausdorffSpace ℝ) → (T25Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace ℝ := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space ℝ)
  have h33 : T25Space ℝ := propLogic0 (TopologyByExample.FunctionallyHausdorffSpace ℝ) (T25Space ℝ) h40 (fact21 branchAxiom1)
  exact h33
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T25Space (ℝ × ℝ) := by
  have h41 : (T25Space ℝ) → (T25Space ℝ) → (T25Space (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : T25Space ℝ := h1
    let : T25Space ℝ := h2
    exact («conditional_rule.product-urysohn.forward» (X := X) (Y := Y) : T25Space (ℝ × ℝ))
  have h32 : T25Space (ℝ × ℝ) := propLogic2 (T25Space ℝ) (T25Space (ℝ × ℝ)) h41 (fact22 branchAxiom1) (fact22 branchAxiom1)
  exact h32
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T25Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := by
  have h42 : ((T25Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (T25Space (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-urysohn» (X := X) (Y := Y) : (T25Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (T25Space (ℝ × ℝ)))
  have h23 : T25Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := propLogic3 (T25Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T25Space (ℝ × ℝ)) h42 (fact17 branchAxiom1) (fact23 branchAxiom1)
  exact h23
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.FunctionallyHausdorffSpace (ℝ × ℝ) := by
  have h45 : (TopologyByExample.FunctionallyHausdorffSpace ℝ) → (TopologyByExample.FunctionallyHausdorffSpace ℝ) → (TopologyByExample.FunctionallyHausdorffSpace (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.FunctionallyHausdorffSpace ℝ := h1
    let : TopologyByExample.FunctionallyHausdorffSpace ℝ := h2
    exact («conditional_rule.product-functionally-hausdorff.forward» (X := X) (Y := Y) : TopologyByExample.FunctionallyHausdorffSpace (ℝ × ℝ))
  have h44 : TopologyByExample.FunctionallyHausdorffSpace (ℝ × ℝ) := propLogic2 (TopologyByExample.FunctionallyHausdorffSpace ℝ) (TopologyByExample.FunctionallyHausdorffSpace (ℝ × ℝ)) h45 (fact21 branchAxiom1) (fact21 branchAxiom1)
  exact h44
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := by
  have h46 : ((TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.FunctionallyHausdorffSpace (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-functionally-hausdorff» (X := X) (Y := Y) : (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.FunctionallyHausdorffSpace (ℝ × ℝ)))
  have h43 : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := propLogic3 (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (ℝ × ℝ)) h46 (fact16 branchAxiom1) (fact25 branchAxiom1)
  exact h43
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h49 : (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h48 : RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h49 (fact15 branchAxiom1)
  exact h48
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace ℝ := by
  have h53 : (TopologyByExample.RealcompactSpace ℝ) → (CompletelyRegularSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.RealcompactSpace ℝ := h1
    exact («conditional_rule.realcompact-implies-completely-regular» (X := X) : CompletelyRegularSpace ℝ)
  have h52 : CompletelyRegularSpace ℝ := propLogic1 (CompletelyRegularSpace ℝ) (TopologyByExample.RealcompactSpace ℝ) h53 (fact3 branchAxiom1)
  exact h52
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace ℝ := by
  have h54 : (CompletelyRegularSpace ℝ) → (RegularSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : CompletelyRegularSpace ℝ := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace ℝ)
  have h51 : RegularSpace ℝ := propLogic0 (CompletelyRegularSpace ℝ) (RegularSpace ℝ) h54 (fact28 branchAxiom1)
  exact h51
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace (ℝ × ℝ) := by
  have h55 : (RegularSpace ℝ) → (RegularSpace ℝ) → (RegularSpace (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : RegularSpace ℝ := h1
    let : RegularSpace ℝ := h2
    exact («conditional_rule.product-regular.forward» (X := X) (Y := Y) : RegularSpace (ℝ × ℝ))
  have h50 : RegularSpace (ℝ × ℝ) := propLogic2 (RegularSpace ℝ) (RegularSpace (ℝ × ℝ)) h55 (fact29 branchAxiom1) (fact29 branchAxiom1)
  exact h50
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := by
  have h56 : ((RegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (RegularSpace (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-regular» (X := X) (Y := Y) : (RegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (RegularSpace (ℝ × ℝ)))
  have h47 : RegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := propLogic3 (RegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (RegularSpace (ℝ × ℝ)) h56 (fact27 branchAxiom1) (fact30 branchAxiom1)
  exact h47
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace (ℝ × ℝ) := by
  have h59 : (CompletelyRegularSpace ℝ) → (CompletelyRegularSpace ℝ) → (CompletelyRegularSpace (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : CompletelyRegularSpace ℝ := h1
    let : CompletelyRegularSpace ℝ := h2
    exact («conditional_rule.product-completely-regular.forward» (X := X) (Y := Y) : CompletelyRegularSpace (ℝ × ℝ))
  have h58 : CompletelyRegularSpace (ℝ × ℝ) := propLogic2 (CompletelyRegularSpace ℝ) (CompletelyRegularSpace (ℝ × ℝ)) h59 (fact28 branchAxiom1) (fact28 branchAxiom1)
  exact h58
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := by
  have h60 : ((CompletelyRegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (CompletelyRegularSpace (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (CompletelyRegularSpace (ℝ × ℝ)))
  have h57 : CompletelyRegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := propLogic3 (CompletelyRegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (CompletelyRegularSpace (ℝ × ℝ)) h60 (fact15 branchAxiom1) (fact32 branchAxiom1)
  exact h57
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.SigmaLocallyFiniteBase ℝ := by
  have h65 : (TopologicalSpace.MetrizableSpace ℝ) → (TopologyByExample.SigmaLocallyFiniteBase ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℝ := h1
    exact («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := X) : TopologyByExample.SigmaLocallyFiniteBase ℝ)
  have h64 : TopologyByExample.SigmaLocallyFiniteBase ℝ := propLogic0 (TopologicalSpace.MetrizableSpace ℝ) (TopologyByExample.SigmaLocallyFiniteBase ℝ) h65 (fact19 branchAxiom1)
  exact h64
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ) := by
  have h66 : (TopologyByExample.SigmaLocallyFiniteBase ℝ) → (TopologyByExample.SigmaLocallyFiniteBase ℝ) → (TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.SigmaLocallyFiniteBase ℝ := h1
    let : TopologyByExample.SigmaLocallyFiniteBase ℝ := h2
    exact («conditional_rule.product-sigma-locally-finite-base.forward» (X := X) (Y := Y) : TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ))
  have h63 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ) := propLogic2 (TopologyByExample.SigmaLocallyFiniteBase ℝ) (TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ)) h66 (fact34 branchAxiom1) (fact34 branchAxiom1)
  exact h63
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (ℝ × ℝ) := by
  have h67 : (RegularSpace (ℝ × ℝ)) → (TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ)) → (NormalSpace (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1 h2
    let : RegularSpace (ℝ × ℝ) := h1
    let : TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ) := h2
    exact («conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := X) : NormalSpace (ℝ × ℝ))
  have h62 : NormalSpace (ℝ × ℝ) := propLogic4 (NormalSpace (ℝ × ℝ)) (RegularSpace (ℝ × ℝ)) (TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ)) h67 (fact30 branchAxiom1) (fact35 branchAxiom1)
  exact h62
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := by
  have h68 : ((NormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (NormalSpace (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-normal» (X := X) (Y := Y) : (NormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (NormalSpace (ℝ × ℝ)))
  have h61 : NormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := propLogic3 (NormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (NormalSpace (ℝ × ℝ)) h68 (fact13 branchAxiom1) (fact36 branchAxiom1)
  exact h61
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by exact TopologyByExample.GoodManifold.not_completelyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
  have h70 : ((CompletelyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (CompletelyNormalSpace (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-completely-normal» (X := X) (Y := Y) : (CompletelyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (CompletelyNormalSpace (ℝ × ℝ)))
  have h69 : ¬(CompletelyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := propLogic8 (CompletelyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (CompletelyNormalSpace (ℝ × ℝ)) h70 (fact38 branchAxiom1)
  exact h69
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h73 : (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h72 : ¬(PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic7 (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h73 (fact38 branchAxiom1)
  exact h72
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
  have h74 : ((PerfectlyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (PerfectlyNormalSpace (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-perfectly-normal» (X := X) (Y := Y) : (PerfectlyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (PerfectlyNormalSpace (ℝ × ℝ)))
  have h71 : ¬(PerfectlyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := propLogic8 (PerfectlyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (ℝ × ℝ)) h74 (fact40 branchAxiom1)
  exact h71
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
  have h76 : Nonempty (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
  have h78 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h78
  have h79 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h79
  have h77 : Nonempty (ℝ × ℝ) := inferInstance
  have h80 : (((PreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) → False)) := by
    clear * - h76 h77
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    let : Nonempty (TopologyByExample.GoodManifold.Space branchAxiom1) := h76
    let : Nonempty (ℝ × ℝ) := h77
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) → False))
  have h75 : ¬(PreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := propLogic9 (PreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) h80
  exact h75
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
  have h82 : Nonempty (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
  have h84 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h84
  have h85 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h85
  have h83 : Nonempty (ℝ × ℝ) := inferInstance
  have h86 : (((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) → False)) := by
    clear * - h82 h83
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    let : Nonempty (TopologyByExample.GoodManifold.Space branchAxiom1) := h82
    let : Nonempty (ℝ × ℝ) := h83
    exact («conditional_rule.sum-not-path-connected» (X := X) (Y := Y) : ((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) → False))
  have h81 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := propLogic9 (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) h86
  exact h81
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
  have h88 : (TopologyByExample.ArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) → (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := (TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)
    intro h1
    let : TopologyByExample.ArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))
  have h87 : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := propLogic10 (TopologyByExample.ArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) h88 (fact43 branchAxiom1)
  exact h87
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h92 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h91 : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h92 (fact45 branchAxiom1)
  exact h91
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h93 : (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h90 : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h93 (fact46 branchAxiom1)
  exact h90
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace ℝ := by
  have h96 : (LocallyPathConnectedSpace ℝ) → (LocallyConnectedSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : LocallyPathConnectedSpace ℝ := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace ℝ)
  have h95 : LocallyConnectedSpace ℝ := propLogic1 (LocallyConnectedSpace ℝ) (LocallyPathConnectedSpace ℝ) h96 (fact48 branchAxiom1)
  exact h95
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (ℝ × ℝ) := by
  have h97 : (LocallyConnectedSpace ℝ) → (LocallyConnectedSpace ℝ) → (LocallyConnectedSpace (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : LocallyConnectedSpace ℝ := h1
    let : LocallyConnectedSpace ℝ := h2
    exact («conditional_rule.product-locally-connected.forward» (X := X) (Y := Y) : LocallyConnectedSpace (ℝ × ℝ))
  have h94 : LocallyConnectedSpace (ℝ × ℝ) := propLogic2 (LocallyConnectedSpace ℝ) (LocallyConnectedSpace (ℝ × ℝ)) h97 (fact49 branchAxiom1) (fact49 branchAxiom1)
  exact h94
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := by
  have h98 : ((LocallyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (LocallyConnectedSpace (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-locally-connected» (X := X) (Y := Y) : (LocallyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (LocallyConnectedSpace (ℝ × ℝ)))
  have h89 : LocallyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := propLogic3 (LocallyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyConnectedSpace (ℝ × ℝ)) h98 (fact47 branchAxiom1) (fact50 branchAxiom1)
  exact h89
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace (ℝ × ℝ) := by
  have h101 : (LocallyPathConnectedSpace ℝ) → (LocallyPathConnectedSpace ℝ) → (LocallyPathConnectedSpace (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : LocallyPathConnectedSpace ℝ := h1
    let : LocallyPathConnectedSpace ℝ := h2
    exact («conditional_rule.product-locally-path-connected.forward» (X := X) (Y := Y) : LocallyPathConnectedSpace (ℝ × ℝ))
  have h100 : LocallyPathConnectedSpace (ℝ × ℝ) := propLogic2 (LocallyPathConnectedSpace ℝ) (LocallyPathConnectedSpace (ℝ × ℝ)) h101 (fact48 branchAxiom1) (fact48 branchAxiom1)
  exact h100
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := by
  have h102 : ((LocallyPathConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (LocallyPathConnectedSpace (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-locally-path-connected» (X := X) (Y := Y) : (LocallyPathConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (LocallyPathConnectedSpace (ℝ × ℝ)))
  have h99 : LocallyPathConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := propLogic3 (LocallyPathConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (ℝ × ℝ)) h102 (fact46 branchAxiom1) (fact52 branchAxiom1)
  exact h99
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocallyArcConnectedSpace ℝ := TopologyByExample.locallyArcConnectedSpace_of_normedSpace
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocallyArcConnectedSpace (ℝ × ℝ) := by
  have h105 : (TopologyByExample.LocallyArcConnectedSpace ℝ) → (TopologyByExample.LocallyArcConnectedSpace ℝ) → (TopologyByExample.LocallyArcConnectedSpace (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace ℝ := h1
    let : TopologyByExample.LocallyArcConnectedSpace ℝ := h2
    exact («conditional_rule.product-locally-arc-connected» (X := X) (Y := Y) : TopologyByExample.LocallyArcConnectedSpace (ℝ × ℝ))
  have h104 : TopologyByExample.LocallyArcConnectedSpace (ℝ × ℝ) := propLogic2 (TopologyByExample.LocallyArcConnectedSpace ℝ) (TopologyByExample.LocallyArcConnectedSpace (ℝ × ℝ)) h105 (fact54 branchAxiom1) (fact54 branchAxiom1)
  exact h104
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := by
  have h106 : ((TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.LocallyArcConnectedSpace (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-locally-arc-connected» (X := X) (Y := Y) : (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.LocallyArcConnectedSpace (ℝ × ℝ)))
  have h103 : TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := propLogic3 (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (ℝ × ℝ)) h106 (fact45 branchAxiom1) (fact55 branchAxiom1)
  exact h103
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
  have h108 : (TopologyByExample.BiconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) → (PreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := (TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)
    intro h1
    let : TopologyByExample.BiconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := h1
    exact («conditional_rule.biconnected-implies-connected» (X := X) : PreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))
  have h107 : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := propLogic10 (TopologyByExample.BiconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (PreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) h108 (fact42 branchAxiom1)
  exact h107
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h114 : (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h113 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h114 (fact40 branchAxiom1)
  exact h113
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h115 : (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h112 : ¬(DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h115 (fact58 branchAxiom1)
  exact h112
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h116 : (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h111 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic35 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h116 (fact46 branchAxiom1) (fact59 branchAxiom1)
  exact h111
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
  have h117 : ((TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-totally-path-disconnected» (X := X) (Y := Y) : (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)))
  have h110 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := propLogic8 (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) h117 (fact60 branchAxiom1)
  exact h110
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
  have h118 : (T1Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) → (TopologyByExample.HasDispersionPoint ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) → (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := (TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)
    intro h1 h2
    let : T1Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := h1
    let : TopologyByExample.HasDispersionPoint ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)) := h2
    exact («conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))
  have h109 : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := propLogic16 (TopologyByExample.HasDispersionPoint ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (T1Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) h118 (fact10 branchAxiom1) (fact61 branchAxiom1)
  exact h109
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
  have h120 : Nonempty (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
  have h122 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h122
  have h123 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h123
  have h121 : Nonempty (ℝ × ℝ) := inferInstance
  have h124 : (((TopologyByExample.StronglyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) → False)) := by
    clear * - h120 h121
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    let : Nonempty (TopologyByExample.GoodManifold.Space branchAxiom1) := h120
    let : Nonempty (ℝ × ℝ) := h121
    exact («conditional_rule.sum-not-strongly-connected» (X := X) (Y := Y) : ((TopologyByExample.StronglyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) → False))
  have h119 : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := propLogic9 (TopologyByExample.StronglyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) h124
  exact h119
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h129 : (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h128 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h129 (fact64 branchAxiom1)
  exact h128
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h130 : (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h127 : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h130 (fact65 branchAxiom1)
  exact h127
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h131 : (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h126 : ¬(TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic17 (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h131 (fact66 branchAxiom1) (fact59 branchAxiom1)
  exact h126
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
  have h132 : ((TotallyDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TotallyDisconnectedSpace (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-totally-disconnected» (X := X) (Y := Y) : (TotallyDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TotallyDisconnectedSpace (ℝ × ℝ)))
  have h125 : ¬(TotallyDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := propLogic8 (TotallyDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallyDisconnectedSpace (ℝ × ℝ)) h132 (fact67 branchAxiom1)
  exact h125
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h135 : (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h134 : ¬(TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic7 (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h135 (fact67 branchAxiom1)
  exact h134
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallySeparatedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
  have h136 : ((TotallySeparatedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TotallySeparatedSpace (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TotallySeparatedSpace (ℝ × ℝ)))
  have h133 : ¬(TotallySeparatedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := propLogic8 (TotallySeparatedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallySeparatedSpace (ℝ × ℝ)) h136 (fact69 branchAxiom1)
  exact h133
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h139 : (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h138 : ¬(ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic17 (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h139 (fact47 branchAxiom1) (fact40 branchAxiom1)
  exact h138
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(ZeroDimensionalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
  have h140 : ((ZeroDimensionalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (ZeroDimensionalSpace (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-zero-dimensional» (X := X) (Y := Y) : (ZeroDimensionalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (ZeroDimensionalSpace (ℝ × ℝ)))
  have h137 : ¬(ZeroDimensionalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := propLogic8 (ZeroDimensionalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (ZeroDimensionalSpace (ℝ × ℝ)) h140 (fact71 branchAxiom1)
  exact h137
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h143 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h142 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic27 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h143 (fact45 branchAxiom1) (fact59 branchAxiom1)
  exact h142
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
  have h144 : ((TopologyByExample.ScatteredSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-scattered» (X := X) (Y := Y) : (TopologyByExample.ScatteredSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace (ℝ × ℝ)))
  have h141 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := propLogic8 (TopologyByExample.ScatteredSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (ℝ × ℝ)) h144 (fact73 branchAxiom1)
  exact h141
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
  have h146 : ((DiscreteTopology ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (DiscreteTopology (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (DiscreteTopology (ℝ × ℝ)))
  have h145 : ¬(DiscreteTopology ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := propLogic8 (DiscreteTopology ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (DiscreteTopology (ℝ × ℝ)) h146 (fact59 branchAxiom1)
  exact h145
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
  have h148 : ((TopologicalSpace.MetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace (ℝ × ℝ)))
  have h147 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := propLogic8 (TopologicalSpace.MetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (ℝ × ℝ)) h148 (fact58 branchAxiom1)
  exact h147
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h151 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h150 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h151 (fact58 branchAxiom1)
  exact h150
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
  have h152 : ((TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-completely-metrizable» (X := X) (Y := Y) : (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ)))
  have h149 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := propLogic8 (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ)) h152 (fact77 branchAxiom1)
  exact h149
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by exact TopologyByExample.GoodManifold.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := by
  have h154 : ((TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.CountablyMetacompactSpace (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := ℝ × ℝ
    exact («conditional_rule.sum-countably-metacompact» (X := X) (Y := Y) : (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ↔ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) ∧ (TopologyByExample.CountablyMetacompactSpace (ℝ × ℝ)))
  have h153 : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) := propLogic8 (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.CountablyMetacompactSpace (ℝ × ℝ)) h154 (fact79 branchAxiom1)
  exact h153
end conditionalProof21
open conditionalProof21 in
theorem conditionalWitness21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : (T0Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ∧ (T1Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ∧ (T2Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ∧ (T25Space ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ∧ (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ∧ (RegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ∧ (CompletelyRegularSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ∧ (NormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))) ∧ (LocallyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ∧ (LocallyPathConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ∧ (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.GoodManifold.Space branchAxiom1) ⊕ (ℝ × ℝ)))) :=
  ⟨(fact8 branchAxiom1), (fact10 branchAxiom1), (fact12 branchAxiom1), (fact24 branchAxiom1), (fact26 branchAxiom1), (fact31 branchAxiom1), (fact33 branchAxiom1), (fact37 branchAxiom1), (fact39 branchAxiom1), (fact41 branchAxiom1), (fact42 branchAxiom1), (fact43 branchAxiom1), (fact44 branchAxiom1), (fact51 branchAxiom1), (fact53 branchAxiom1), (fact56 branchAxiom1), (fact57 branchAxiom1), (fact62 branchAxiom1), (fact63 branchAxiom1), (fact61 branchAxiom1), (fact68 branchAxiom1), (fact70 branchAxiom1), (fact72 branchAxiom1), (fact74 branchAxiom1), (fact75 branchAxiom1), (fact76 branchAxiom1), (fact78 branchAxiom1), (fact80 branchAxiom1)⟩

namespace conditionalProof42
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
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := by
  have h8 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-has-closed-point» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h7 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := propLogic36 (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h8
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
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly := by
  have h17 : (TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1
    let : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := h1
    exact («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly)
  have h16 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly := propLogic1 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly) (TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly) h17 (fact5 branchAxiom1)
  exact h16
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T25Space TopologyByExample.Butterfly := by
  have h18 : (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly) → (T25Space TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space TopologyByExample.Butterfly)
  have h15 : T25Space TopologyByExample.Butterfly := propLogic0 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly) (T25Space TopologyByExample.Butterfly) h18 (fact6 branchAxiom1)
  exact h15
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T2Space TopologyByExample.Butterfly := by
  have h19 : (T25Space TopologyByExample.Butterfly) → (T2Space TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1
    let : T25Space TopologyByExample.Butterfly := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space TopologyByExample.Butterfly)
  have h14 : T2Space TopologyByExample.Butterfly := propLogic1 (T2Space TopologyByExample.Butterfly) (T25Space TopologyByExample.Butterfly) h19 (fact7 branchAxiom1)
  exact h14
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T1Space TopologyByExample.Butterfly := by
  have h20 : (T2Space TopologyByExample.Butterfly) → (T1Space TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1
    let : T2Space TopologyByExample.Butterfly := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.Butterfly)
  have h13 : T1Space TopologyByExample.Butterfly := propLogic1 (T1Space TopologyByExample.Butterfly) (T2Space TopologyByExample.Butterfly) h20 (fact8 branchAxiom1)
  exact h13
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T0Space TopologyByExample.Butterfly := by
  have h21 : (T1Space TopologyByExample.Butterfly) → (T0Space TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1
    let : T1Space TopologyByExample.Butterfly := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.Butterfly)
  have h12 : T0Space TopologyByExample.Butterfly := propLogic1 (T0Space TopologyByExample.Butterfly) (T1Space TopologyByExample.Butterfly) h21 (fact9 branchAxiom1)
  exact h12
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := by
  have h22 : ((T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) ↔ (T0Space TopologyByExample.Butterfly)) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-t0» (X := X) : (T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) ↔ (T0Space TopologyByExample.Butterfly))
  have h11 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := propLogic50 (T0Space TopologyByExample.Butterfly) (T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h22 (fact10 branchAxiom1)
  exact h11
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h23 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-t0» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h1 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic41 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h23 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact4 branchAxiom1) (fact11 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h26 : Nonempty TopologyByExample.Butterfly := inferInstance
  have h27 : (((T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False)) := by
    clear * - h26
    let X : Type _ := TopologyByExample.Butterfly
    let : Nonempty TopologyByExample.Butterfly := h26
    exact («conditional_rule.open-extension-not-t1» (X := X) : ((T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False))
  have h25 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic9 (T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h27
  exact h25
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h28 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-t1» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h24 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h28 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact13 branchAxiom1)
  exact h24
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h31 : Nonempty TopologyByExample.Butterfly := inferInstance
  have h32 : (((T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False)) := by
    clear * - h31
    let X : Type _ := TopologyByExample.Butterfly
    let : Nonempty TopologyByExample.Butterfly := h31
    exact («conditional_rule.open-extension-not-t2» (X := X) : ((T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False))
  have h30 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic9 (T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h32
  exact h30
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h33 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-t2» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h29 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h33 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact15 branchAxiom1)
  exact h29
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h36 : Nonempty TopologyByExample.Butterfly := inferInstance
  have h37 : (((T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False)) := by
    clear * - h36
    let X : Type _ := TopologyByExample.Butterfly
    let : Nonempty TopologyByExample.Butterfly := h36
    exact («conditional_rule.open-extension-not-urysohn» (X := X) : ((T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False))
  have h35 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic9 (T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h37
  exact h35
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h38 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-urysohn» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h34 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h38 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact17 branchAxiom1)
  exact h34
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h41 : Nonempty TopologyByExample.Butterfly := inferInstance
  have h42 : (((TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False)) := by
    clear * - h41
    let X : Type _ := TopologyByExample.Butterfly
    let : Nonempty TopologyByExample.Butterfly := h41
    exact («conditional_rule.open-extension-not-functionally-hausdorff» (X := X) : ((TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False))
  have h40 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic9 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h42
  exact h40
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h43 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-functionally-hausdorff» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h39 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic39 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h43 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact19 branchAxiom1)
  exact h39
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h46 : Nonempty TopologyByExample.Butterfly := inferInstance
  have h47 : (((RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False)) := by
    clear * - h46
    let X : Type _ := TopologyByExample.Butterfly
    let : Nonempty TopologyByExample.Butterfly := h46
    exact («conditional_rule.open-extension-not-regular» (X := X) : ((RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False))
  have h45 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic9 (RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h47
  exact h45
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h48 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h44 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h48 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact21 branchAxiom1)
  exact h44
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h51 : Nonempty TopologyByExample.Butterfly := inferInstance
  have h52 : (((CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False)) := by
    clear * - h51
    let X : Type _ := TopologyByExample.Butterfly
    let : Nonempty TopologyByExample.Butterfly := h51
    exact («conditional_rule.open-extension-not-completely-regular» (X := X) : ((CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False))
  have h50 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic9 (CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h52
  exact h50
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h53 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-completely-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h49 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic39 (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h53 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact23 branchAxiom1)
  exact h49
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by exact TopologyByExample.GoodManifold.normalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := by
  have h56 : (((NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-normal» (X := X) : ((NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h55 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := propLogic36 (NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h56
  exact h55
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h57 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h54 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic41 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h57 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact25 branchAxiom1) (fact26 branchAxiom1)
  exact h54
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by exact TopologyByExample.GoodManifold.not_completelyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h59 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-completely-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h58 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic44 (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h59 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact28 branchAxiom1)
  exact h58
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h62 : (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h61 : ¬(PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic7 (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h62 (fact28 branchAxiom1)
  exact h61
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h63 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-perfectly-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h60 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h63 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact30 branchAxiom1)
  exact h60
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h67 : (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h66 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h67 (fact32 branchAxiom1)
  exact h66
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h68 : (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h65 : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h68 (fact33 branchAxiom1)
  exact h65
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := by
  have h70 : (((PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-connected» (X := X) : ((PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h69 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := propLogic36 (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h70
  exact h69
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h71 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h64 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic43 (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h71 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact34 branchAxiom1) (fact35 branchAxiom1)
  exact h64
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := by
  have h74 : (((TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h73 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := propLogic36 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h74
  exact h73
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h75 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h72 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic41 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h75 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact33 branchAxiom1) (fact37 branchAxiom1)
  exact h72
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly := by
  have h79 : (RegularSpace TopologyByExample.Butterfly) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly) → (TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1 h2 h3
    let : RegularSpace TopologyByExample.Butterfly := h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := h2
    let : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := h3
    exact («conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly)
  have h78 : TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly := propLogic94 (TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly) (RegularSpace TopologyByExample.Butterfly) h79 (fact39 branchAxiom1) (fact40 branchAxiom1) (fact41 branchAxiom1)
  exact h78
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace TopologyByExample.Butterfly := by
  have h82 : (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly) → (LocallyPathConnectedSpace TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace TopologyByExample.Butterfly)
  have h81 : LocallyPathConnectedSpace TopologyByExample.Butterfly := propLogic0 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly) (LocallyPathConnectedSpace TopologyByExample.Butterfly) h82 (fact41 branchAxiom1)
  exact h81
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology TopologyByExample.Butterfly) := by
  have h84 : (DiscreteTopology TopologyByExample.Butterfly) → (WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1
    let : DiscreteTopology TopologyByExample.Butterfly := h1
    exact («conditional_rule.discrete-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.Butterfly)
  have h83 : ¬(DiscreteTopology TopologyByExample.Butterfly) := propLogic10 (DiscreteTopology TopologyByExample.Butterfly) (WeaklyLocallyCompactSpace TopologyByExample.Butterfly) h84 (fact44 branchAxiom1)
  exact h83
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) := by
  have h85 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) → (LocallyPathConnectedSpace TopologyByExample.Butterfly) → (DiscreteTopology TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly := h1
    let : LocallyPathConnectedSpace TopologyByExample.Butterfly := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Butterfly)
  have h80 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) := propLogic35 (DiscreteTopology TopologyByExample.Butterfly) (LocallyPathConnectedSpace TopologyByExample.Butterfly) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) h85 (fact43 branchAxiom1) (fact45 branchAxiom1)
  exact h80
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := by
  have h86 : (((TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) ∨ (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := X) : ((TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) ∨ (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h77 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := propLogic55 (TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly) (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) h86 (fact42 branchAxiom1) (fact46 branchAxiom1)
  exact h77
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h87 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h76 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic43 (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h87 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact32 branchAxiom1) (fact47 branchAxiom1)
  exact h76
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h91 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h90 : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h91 (fact49 branchAxiom1)
  exact h90
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h92 : (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h89 : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h92 (fact50 branchAxiom1)
  exact h89
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace TopologyByExample.Butterfly := by
  have h95 : (LocallyPathConnectedSpace TopologyByExample.Butterfly) → (LocallyConnectedSpace TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1
    let : LocallyPathConnectedSpace TopologyByExample.Butterfly := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.Butterfly)
  have h94 : LocallyConnectedSpace TopologyByExample.Butterfly := propLogic1 (LocallyConnectedSpace TopologyByExample.Butterfly) (LocallyPathConnectedSpace TopologyByExample.Butterfly) h95 (fact43 branchAxiom1)
  exact h94
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := by
  have h96 : ((LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) ↔ (LocallyConnectedSpace TopologyByExample.Butterfly)) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-locally-connected» (X := X) : (LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) ↔ (LocallyConnectedSpace TopologyByExample.Butterfly))
  have h93 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := propLogic50 (LocallyConnectedSpace TopologyByExample.Butterfly) (LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h96 (fact52 branchAxiom1)
  exact h93
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h97 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-locally-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h88 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic41 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h97 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact51 branchAxiom1) (fact53 branchAxiom1)
  exact h88
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := by
  have h100 : ((LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) ↔ (LocallyPathConnectedSpace TopologyByExample.Butterfly)) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-locally-path-connected» (X := X) : (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) ↔ (LocallyPathConnectedSpace TopologyByExample.Butterfly))
  have h99 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := propLogic50 (LocallyPathConnectedSpace TopologyByExample.Butterfly) (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h100 (fact43 branchAxiom1)
  exact h99
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h101 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-locally-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h98 : LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic41 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h101 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact50 branchAxiom1) (fact55 branchAxiom1)
  exact h98
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := by
  have h104 : (((TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly)) ∧ ((TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-locally-arc-connected» (X := X) : ((TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly)) ∧ ((TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h103 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := propLogic95 (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h104 (fact41 branchAxiom1) (fact47 branchAxiom1)
  exact h103
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h105 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-locally-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h102 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic41 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h105 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact49 branchAxiom1) (fact57 branchAxiom1)
  exact h102
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace TopologyByExample.Butterfly := by
  have h110 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly) → (PreconnectedSpace TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Butterfly)
  have h109 : PreconnectedSpace TopologyByExample.Butterfly := propLogic1 (PreconnectedSpace TopologyByExample.Butterfly) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly) h110 (fact40 branchAxiom1)
  exact h109
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) := by
  have h111 : (PreconnectedSpace TopologyByExample.Butterfly) → (TotallyDisconnectedSpace TopologyByExample.Butterfly) → (DiscreteTopology TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.Butterfly := h1
    let : TotallyDisconnectedSpace TopologyByExample.Butterfly := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Butterfly)
  have h108 : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) := propLogic17 (PreconnectedSpace TopologyByExample.Butterfly) (DiscreteTopology TopologyByExample.Butterfly) (TotallyDisconnectedSpace TopologyByExample.Butterfly) h111 (fact59 branchAxiom1) (fact45 branchAxiom1)
  exact h108
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h112 : (((TotallyDisconnectedSpace TopologyByExample.Butterfly) → (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallyDisconnectedSpace TopologyByExample.Butterfly))) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-dispersion-point» (X := X) : ((TotallyDisconnectedSpace TopologyByExample.Butterfly) → (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallyDisconnectedSpace TopologyByExample.Butterfly)))
  have h107 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic58 (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TotallyDisconnectedSpace TopologyByExample.Butterfly) h112 (fact60 branchAxiom1)
  exact h107
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h113 : Nontrivial (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
  have h114 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * - h113
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    let : Nontrivial (TopologyByExample.GoodManifold.Space branchAxiom1) := h113
    exact («conditional_rule.wedge-not-biconnected-right» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h106 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic49 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h114 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact34 branchAxiom1) (fact35 branchAxiom1) (fact61 branchAxiom1)
  exact h106
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h116 : (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))
  have h115 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic7 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) h116 (fact62 branchAxiom1)
  exact h115
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h121 : (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.t1-implies-r0» (X := X) : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h120 : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h121 (fact1 branchAxiom1)
  exact h120
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h123 : (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.indiscrete-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h122 : ¬(IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h123 (fact30 branchAxiom1)
  exact h122
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h124 : (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.ultraconnected-r0-implies-indiscrete» (X := X) : IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h119 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic35 (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h124 (fact64 branchAxiom1) (fact65 branchAxiom1)
  exact h119
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h125 : (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h118 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic25 (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h125 (fact25 branchAxiom1) (fact66 branchAxiom1)
  exact h118
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h126 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-strongly-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h117 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h126 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact67 branchAxiom1)
  exact h117
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h131 : (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h130 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h131 (fact30 branchAxiom1)
  exact h130
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h132 : (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h129 : ¬(DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h132 (fact69 branchAxiom1)
  exact h129
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h133 : (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h128 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic35 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h133 (fact50 branchAxiom1) (fact70 branchAxiom1)
  exact h128
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h134 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-totally-path-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h127 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h134 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact71 branchAxiom1)
  exact h127
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h137 : (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h136 : ¬(TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic17 (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h137 (fact34 branchAxiom1) (fact70 branchAxiom1)
  exact h136
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h138 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-totally-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h135 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h138 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact73 branchAxiom1)
  exact h135
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h141 : (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h140 : ¬(TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic7 (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h141 (fact73 branchAxiom1)
  exact h140
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h142 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-totally-separated» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h139 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h142 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact75 branchAxiom1)
  exact h139
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h145 : (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h144 : ¬(ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic17 (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h145 (fact51 branchAxiom1) (fact30 branchAxiom1)
  exact h144
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h146 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-zero-dimensional» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h143 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h146 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact77 branchAxiom1)
  exact h143
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h149 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h148 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic27 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h149 (fact49 branchAxiom1) (fact70 branchAxiom1)
  exact h148
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h150 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-scattered» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h147 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h150 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact79 branchAxiom1)
  exact h147
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h152 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-discrete» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h151 : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic44 (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h152 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact70 branchAxiom1)
  exact h151
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h154 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h153 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h154 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact69 branchAxiom1)
  exact h153
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h157 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h156 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h157 (fact69 branchAxiom1)
  exact h156
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h158 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-completely-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h155 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic44 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h158 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact83 branchAxiom1)
  exact h155
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by exact TopologyByExample.GoodManifold.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := by
  have h160 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    exact («conditional_rule.wedge-countably-metacompact» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h159 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) := propLogic44 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h160 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact85 branchAxiom1)
  exact h159
end conditionalProof42
open conditionalProof42 in
theorem conditionalWitness42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ (¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ (¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ (¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ (¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ (¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) :=
  ⟨(fact12 branchAxiom1), (fact14 branchAxiom1), (fact16 branchAxiom1), (fact18 branchAxiom1), (fact20 branchAxiom1), (fact22 branchAxiom1), (fact24 branchAxiom1), (fact27 branchAxiom1), (fact29 branchAxiom1), (fact31 branchAxiom1), (fact36 branchAxiom1), (fact38 branchAxiom1), (fact48 branchAxiom1), (fact54 branchAxiom1), (fact56 branchAxiom1), (fact58 branchAxiom1), (fact62 branchAxiom1), (fact63 branchAxiom1), (fact68 branchAxiom1), (fact72 branchAxiom1), (fact74 branchAxiom1), (fact76 branchAxiom1), (fact78 branchAxiom1), (fact80 branchAxiom1), (fact81 branchAxiom1), (fact82 branchAxiom1), (fact84 branchAxiom1), (fact86 branchAxiom1)⟩

end TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCovering05
