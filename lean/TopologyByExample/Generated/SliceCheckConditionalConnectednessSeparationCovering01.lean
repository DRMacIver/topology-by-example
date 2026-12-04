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
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointBlowUp
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MysiorPlane
public import TopologyByExample.Spaces.MysiorPlaneCovering
public import TopologyByExample.Spaces.NyikosArcSpace
public import TopologyByExample.Spaces.NyikosDowker
public import TopologyByExample.Spaces.NyikosPublicationResults
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Theorems.AlexandrovSpaces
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
public import TopologyByExample.Theorems.IndiscreteCardinality
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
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
# Conditional witness shard 01 for `connectedness-separation-covering`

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

namespace TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCovering01
open TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCoveringCore

namespace conditionalProof5
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h2 : (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h1 : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic5 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h2 (fact0 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h4 : (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h3 : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic4 (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h4 (fact2 branchAxiom1)
  exact h3
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h7 : (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := X) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h6 : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic7 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h7 (fact2 branchAxiom1) (fact4 branchAxiom1)
  exact h6
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h8 : (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.t0-regular-implies-urysohn» (X := X) : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h5 : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic19 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h8 (fact1 branchAxiom1) (fact5 branchAxiom1)
  exact h5
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h11 : (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h10 : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic4 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h11 (fact7 branchAxiom1)
  exact h10
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h12 : (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h9 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic43 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h12 (fact8 branchAxiom1) (fact1 branchAxiom1)
  exact h9
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h14 : (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h13 : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic5 (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h14 (fact10 branchAxiom1)
  exact h13
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by exact TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace _ _
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h17 : (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h16 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic2 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h17 (fact12 branchAxiom1)
  exact h16
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h18 : (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h15 : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic2 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h18 (fact13 branchAxiom1)
  exact h15
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h21 : (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h20 : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic50 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h21 (fact0 branchAxiom1) (fact3 branchAxiom1)
  exact h20
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h24 : (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.fully-t4-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h23 : ¬(TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic2 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h24 (fact13 branchAxiom1)
  exact h23
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h25 : (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-fully-t4» (X := X) : TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h22 : ¬(DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h25 (fact16 branchAxiom1)
  exact h22
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h26 : (PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h19 : ¬(PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic44 (PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h26 (fact15 branchAxiom1) (fact17 branchAxiom1)
  exact h19
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h28 : (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h27 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic2 (PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h28 (fact18 branchAxiom1)
  exact h27
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Subsingleton (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h31 : (Subsingleton (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : Subsingleton (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.subsingleton-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h30 : ¬(Subsingleton (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic2 (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Subsingleton (TopologyByExample.NyikosDowker.Space branchAxiom1)) h31 (fact17 branchAxiom1)
  exact h30
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h32 : (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (Subsingleton (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.arc-connected-scattered-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h29 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic21 (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Subsingleton (TopologyByExample.NyikosDowker.Space branchAxiom1)) h32 (fact0 branchAxiom1) (fact20 branchAxiom1)
  exact h29
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h34 : (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h33 : ¬(LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic44 (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h34 (fact7 branchAxiom1) (fact14 branchAxiom1)
  exact h33
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h36 : (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h35 : ¬(LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic2 (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h36 (fact22 branchAxiom1)
  exact h35
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h38 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h37 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic45 (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h38 (fact0 branchAxiom1) (fact17 branchAxiom1)
  exact h37
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h40 : (TopologyByExample.BiconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologyByExample.BiconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.biconnected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h39 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (TopologyByExample.BiconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h40 (fact18 branchAxiom1)
  exact h39
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h42 : (TopologyByExample.HasDispersionPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.BiconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h41 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic2 (TopologyByExample.BiconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.HasDispersionPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) h42 (fact25 branchAxiom1)
  exact h41
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h45 : (IndiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : IndiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.indiscrete-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h44 : ¬(IndiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (IndiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h45 (fact14 branchAxiom1)
  exact h44
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h46 : (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (IndiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := X) : IndiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h43 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic46 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (IndiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h46 (fact8 branchAxiom1) (fact27 branchAxiom1)
  exact h43
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h48 : (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h47 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic5 (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h48 (fact15 branchAxiom1)
  exact h47
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h50 : (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h49 : TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic51 (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h50 (fact7 branchAxiom1) (fact1 branchAxiom1)
  exact h49
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h52 : (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h51 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h52 (fact14 branchAxiom1)
  exact h51
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h54 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h53 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h54 (fact31 branchAxiom1)
  exact h53
end conditionalProof5
open conditionalProof5 in
theorem conditionalWitness5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (¬(DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  ⟨(fact1 branchAxiom1), (fact3 branchAxiom1), (fact2 branchAxiom1), (fact6 branchAxiom1), (fact9 branchAxiom1), (fact5 branchAxiom1), (fact8 branchAxiom1), (fact11 branchAxiom1), (fact10 branchAxiom1), (fact14 branchAxiom1), (fact18 branchAxiom1), (fact19 branchAxiom1), (fact21 branchAxiom1), (fact22 branchAxiom1), (fact23 branchAxiom1), (fact24 branchAxiom1), (fact25 branchAxiom1), (fact26 branchAxiom1), (fact28 branchAxiom1), (fact29 branchAxiom1), (fact15 branchAxiom1), (fact30 branchAxiom1), (fact7 branchAxiom1), (fact0 branchAxiom1), (fact17 branchAxiom1), (fact31 branchAxiom1), (fact32 branchAxiom1), (fact12 branchAxiom1)⟩

namespace conditionalProof6
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h4 : (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : T2Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h3 : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic4 (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h4 (fact0 branchAxiom1)
  exact h3
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h5 : (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h2 : T0Space (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic4 (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h5 (fact1 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : DiscreteTopology ℕ := by
  have h8 : DiscreteTopology ℕ := (by
    let X := ℕ
    exact (inferInstance))
  exact h8
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace ℕ := by
  have h9 : (DiscreteTopology ℕ) → (TopologyByExample.ScatteredSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : DiscreteTopology ℕ := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace ℕ)
  have h7 : TopologyByExample.ScatteredSpace ℕ := propLogic5 (DiscreteTopology ℕ) (TopologyByExample.ScatteredSpace ℕ) h9 (fact3 branchAxiom1)
  exact h7
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space ℕ := by
  have h10 : (TopologyByExample.ScatteredSpace ℕ) → (T0Space ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : TopologyByExample.ScatteredSpace ℕ := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space ℕ)
  have h6 : T0Space ℕ := propLogic5 (TopologyByExample.ScatteredSpace ℕ) (T0Space ℕ) h10 (fact4 branchAxiom1)
  exact h6
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := by
  have h11 : (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T0Space ℕ) → (T0Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    intro h1 h2
    let : T0Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : T0Space ℕ := h2
    exact («conditional_rule.product-t0.forward» (X := X) (Y := Y) : T0Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))
  have h1 : T0Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := propLogic7 (T0Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T0Space ℕ) h11 (fact2 branchAxiom1) (fact5 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace ℕ := by
  have h16 : (DiscreteTopology ℕ) → (TopologicalSpace.MetrizableSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : DiscreteTopology ℕ := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace ℕ)
  have h15 : TopologicalSpace.MetrizableSpace ℕ := propLogic5 (DiscreteTopology ℕ) (TopologicalSpace.MetrizableSpace ℕ) h16 (fact3 branchAxiom1)
  exact h15
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ℕ := by
  have h17 : (TopologicalSpace.MetrizableSpace ℕ) → (T2Space ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℕ := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space ℕ)
  have h14 : T2Space ℕ := propLogic5 (TopologicalSpace.MetrizableSpace ℕ) (T2Space ℕ) h17 (fact7 branchAxiom1)
  exact h14
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ℕ := by
  have h18 : (T2Space ℕ) → (T1Space ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : T2Space ℕ := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space ℕ)
  have h13 : T1Space ℕ := propLogic4 (T1Space ℕ) (T2Space ℕ) h18 (fact8 branchAxiom1)
  exact h13
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := by
  have h19 : (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T1Space ℕ) → (T1Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    intro h1 h2
    let : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : T1Space ℕ := h2
    exact («conditional_rule.product-t1.forward» (X := X) (Y := Y) : T1Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))
  have h12 : T1Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := propLogic7 (T1Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space ℕ) h19 (fact1 branchAxiom1) (fact9 branchAxiom1)
  exact h12
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := by
  have h21 : (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T2Space ℕ) → (T2Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    intro h1 h2
    let : T2Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : T2Space ℕ := h2
    exact («conditional_rule.product-t2.forward» (X := X) (Y := Y) : T2Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))
  have h20 : T2Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := propLogic7 (T2Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space ℕ) h21 (fact0 branchAxiom1) (fact8 branchAxiom1)
  exact h20
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h27 : (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h26 : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic5 (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h27 (fact12 branchAxiom1)
  exact h26
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : R0Space (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h29 : (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.t1-implies-r0» (X := X) : R0Space (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h28 : R0Space (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic4 (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h29 (fact1 branchAxiom1)
  exact h28
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h30 : (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : R0Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.normal-r0-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h25 : CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic7 (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h30 (fact13 branchAxiom1) (fact14 branchAxiom1)
  exact h25
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h31 : (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : T0Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h24 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic43 (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h31 (fact15 branchAxiom1) (fact2 branchAxiom1)
  exact h24
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h32 : (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h23 : T25Space (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic5 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h32 (fact16 branchAxiom1)
  exact h23
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ℕ := by
  have h35 : (TopologicalSpace.MetrizableSpace ℕ) → (RegularSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℕ := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace ℕ)
  have h34 : RegularSpace ℕ := propLogic5 (TopologicalSpace.MetrizableSpace ℕ) (RegularSpace ℕ) h35 (fact7 branchAxiom1)
  exact h34
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space ℕ := by
  have h36 : (T0Space ℕ) → (RegularSpace ℕ) → (T25Space ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1 h2
    let : T0Space ℕ := h1
    let : RegularSpace ℕ := h2
    exact («conditional_rule.t0-regular-implies-urysohn» (X := X) : T25Space ℕ)
  have h33 : T25Space ℕ := propLogic19 (RegularSpace ℕ) (T0Space ℕ) (T25Space ℕ) h36 (fact5 branchAxiom1) (fact18 branchAxiom1)
  exact h33
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := by
  have h37 : (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T25Space ℕ) → (T25Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    intro h1 h2
    let : T25Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : T25Space ℕ := h2
    exact («conditional_rule.product-urysohn.forward» (X := X) (Y := Y) : T25Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))
  have h22 : T25Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := propLogic7 (T25Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T25Space ℕ) h37 (fact17 branchAxiom1) (fact19 branchAxiom1)
  exact h22
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ℕ := by
  have h42 : (DiscreteTopology ℕ) → (ZeroDimensionalSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : DiscreteTopology ℕ := h1
    exact («conditional_rule.discrete-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace ℕ)
  have h41 : ZeroDimensionalSpace ℕ := propLogic5 (DiscreteTopology ℕ) (ZeroDimensionalSpace ℕ) h42 (fact3 branchAxiom1)
  exact h41
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ℕ := by
  have h43 : (ZeroDimensionalSpace ℕ) → (CompletelyRegularSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : ZeroDimensionalSpace ℕ := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace ℕ)
  have h40 : CompletelyRegularSpace ℕ := propLogic4 (CompletelyRegularSpace ℕ) (ZeroDimensionalSpace ℕ) h43 (fact21 branchAxiom1)
  exact h40
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace ℕ := by
  have h44 : (CompletelyRegularSpace ℕ) → (T0Space ℕ) → (TopologyByExample.FunctionallyHausdorffSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1 h2
    let : CompletelyRegularSpace ℕ := h1
    let : T0Space ℕ := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace ℕ)
  have h39 : TopologyByExample.FunctionallyHausdorffSpace ℕ := propLogic43 (CompletelyRegularSpace ℕ) (TopologyByExample.FunctionallyHausdorffSpace ℕ) (T0Space ℕ) h44 (fact22 branchAxiom1) (fact5 branchAxiom1)
  exact h39
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := by
  have h45 : (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace ℕ) → (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    intro h1 h2
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace ℕ := h2
    exact («conditional_rule.product-functionally-hausdorff.forward» (X := X) (Y := Y) : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))
  have h38 : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := propLogic7 (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace ℕ) h45 (fact16 branchAxiom1) (fact23 branchAxiom1)
  exact h38
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h48 : (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h47 : RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic5 (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h48 (fact15 branchAxiom1)
  exact h47
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := by
  have h49 : (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (RegularSpace ℕ) → (RegularSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    intro h1 h2
    let : RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : RegularSpace ℕ := h2
    exact («conditional_rule.product-regular.forward» (X := X) (Y := Y) : RegularSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))
  have h46 : RegularSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := propLogic7 (RegularSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (RegularSpace ℕ) h49 (fact25 branchAxiom1) (fact18 branchAxiom1)
  exact h46
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := by
  have h51 : (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyRegularSpace ℕ) → (CompletelyRegularSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : CompletelyRegularSpace ℕ := h2
    exact («conditional_rule.product-completely-regular.forward» (X := X) (Y := Y) : CompletelyRegularSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))
  have h50 : CompletelyRegularSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := propLogic7 (CompletelyRegularSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (CompletelyRegularSpace ℕ) h51 (fact15 branchAxiom1) (fact22 branchAxiom1)
  exact h50
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := by
  have h54 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h54
  have h53 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h54
    exact (inferInstance))
  have h55 : (((DiscreteTopology ℕ) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (NormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) ∧ ((DiscreteTopology ℕ) → (NormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)))) := by
    clear * - h53
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty ℕ := h53
    exact («conditional_rule.product-with-discrete-second-factor-normal» (X := X) (Y := Y) : ((DiscreteTopology ℕ) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (NormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) ∧ ((DiscreteTopology ℕ) → (NormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))))
  have h52 : NormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := propLogic74 (DiscreteTopology ℕ) (NormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h55 (fact3 branchAxiom1) (fact13 branchAxiom1)
  exact h52
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := by
  have h58 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h58
  have h57 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h58
    exact (inferInstance))
  have h59 : (((DiscreteTopology ℕ) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyNormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) ∧ ((DiscreteTopology ℕ) → (CompletelyNormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)))) := by
    clear * - h57
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty ℕ := h57
    exact («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := X) (Y := Y) : ((DiscreteTopology ℕ) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyNormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) ∧ ((DiscreteTopology ℕ) → (CompletelyNormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))))
  have h56 : CompletelyNormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := propLogic75 (CompletelyNormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (DiscreteTopology ℕ) h59 (fact3 branchAxiom1) (fact12 branchAxiom1)
  exact h56
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by exact TopologyByExample.NyikosArcSpace.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h63 : (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h62 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic2 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h63 (fact30 branchAxiom1)
  exact h62
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h64 : (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h61 : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic2 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h64 (fact31 branchAxiom1)
  exact h61
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
  have h66 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h66
  have h65 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h66
    exact (inferInstance))
  have h67 : (((PerfectlyNormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)))) := by
    clear * - h65
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty ℕ := h65
    exact («conditional_rule.product-perfectly-normal-first-factor» (X := X) (Y := Y) : ((PerfectlyNormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))))
  have h60 : ¬(PerfectlyNormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := propLogic14 (PerfectlyNormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h67 (fact32 branchAxiom1)
  exact h60
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ℕ) := by
  have h72 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h72
  have h71 : ¬(Finite ℕ) := (by
    let X := ℕ
    let h_infinite := h72
    exact (Infinite.not_finite))
  exact h71
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Subsingleton ℕ) := by
  have h73 : (Subsingleton ℕ) → (Finite ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : Subsingleton ℕ := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite ℕ)
  have h70 : ¬(Subsingleton ℕ) := propLogic2 (Finite ℕ) (Subsingleton ℕ) h73 (fact34 branchAxiom1)
  exact h70
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ℕ) := by
  have h74 : (DiscreteTopology ℕ) → (PreconnectedSpace ℕ) → (Subsingleton ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1 h2
    let : DiscreteTopology ℕ := h1
    let : PreconnectedSpace ℕ := h2
    exact («conditional_rule.discrete-connected-implies-subsingleton» (X := X) : Subsingleton ℕ)
  have h69 : ¬(PreconnectedSpace ℕ) := propLogic27 (PreconnectedSpace ℕ) (DiscreteTopology ℕ) (Subsingleton ℕ) h74 (fact3 branchAxiom1) (fact35 branchAxiom1)
  exact h69
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
  have h75 : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  have h77 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h77
  have h76 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h77
    exact (inferInstance))
  have h78 : ((PreconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (PreconnectedSpace ℕ)) := by
    clear * - h75 h76
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := h75
    let : Nonempty ℕ := h76
    exact («conditional_rule.product-connected» (X := X) (Y := Y) : (PreconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (PreconnectedSpace ℕ))
  have h68 : ¬(PreconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := propLogic25 (PreconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (PreconnectedSpace ℕ) h78 (fact36 branchAxiom1)
  exact h68
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace ℕ) := by
  have h81 : (TopologyByExample.PathPreconnectedSpace ℕ) → (PreconnectedSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : TopologyByExample.PathPreconnectedSpace ℕ := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace ℕ)
  have h80 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) := propLogic2 (PreconnectedSpace ℕ) (TopologyByExample.PathPreconnectedSpace ℕ) h81 (fact36 branchAxiom1)
  exact h80
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
  have h82 : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  have h84 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h84
  have h83 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h84
    exact (inferInstance))
  have h85 : ((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (TopologyByExample.PathPreconnectedSpace ℕ)) := by
    clear * - h82 h83
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := h82
    let : Nonempty ℕ := h83
    exact («conditional_rule.product-path-connected» (X := X) (Y := Y) : (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (TopologyByExample.PathPreconnectedSpace ℕ))
  have h79 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := propLogic25 (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace ℕ) h85 (fact38 branchAxiom1)
  exact h79
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
  have h87 : (TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) → (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := (TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)
    intro h1
    let : TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))
  have h86 : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := propLogic3 (TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) h87 (fact39 branchAxiom1)
  exact h86
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h90 : (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h89 : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic4 (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h90 (fact41 branchAxiom1)
  exact h89
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace ℕ := by
  have h92 : (DiscreteTopology ℕ) → (LocallyConnectedSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : DiscreteTopology ℕ := h1
    exact («conditional_rule.discrete-implies-locally-connected» (X := X) : LocallyConnectedSpace ℕ)
  have h91 : LocallyConnectedSpace ℕ := propLogic5 (DiscreteTopology ℕ) (LocallyConnectedSpace ℕ) h92 (fact3 branchAxiom1)
  exact h91
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := by
  have h93 : (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyConnectedSpace ℕ) → (LocallyConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : LocallyConnectedSpace ℕ := h2
    exact («conditional_rule.product-locally-connected.forward» (X := X) (Y := Y) : LocallyConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))
  have h88 : LocallyConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := propLogic7 (LocallyConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyConnectedSpace ℕ) h93 (fact42 branchAxiom1) (fact43 branchAxiom1)
  exact h88
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace ℕ := by
  have h97 : (DiscreteTopology ℕ) → (TopologyByExample.LocallyArcConnectedSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : DiscreteTopology ℕ := h1
    exact («conditional_rule.discrete-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace ℕ)
  have h96 : TopologyByExample.LocallyArcConnectedSpace ℕ := propLogic5 (DiscreteTopology ℕ) (TopologyByExample.LocallyArcConnectedSpace ℕ) h97 (fact3 branchAxiom1)
  exact h96
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace ℕ := by
  have h98 : (TopologyByExample.LocallyArcConnectedSpace ℕ) → (LocallyPathConnectedSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace ℕ := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace ℕ)
  have h95 : LocallyPathConnectedSpace ℕ := propLogic5 (TopologyByExample.LocallyArcConnectedSpace ℕ) (LocallyPathConnectedSpace ℕ) h98 (fact45 branchAxiom1)
  exact h95
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := by
  have h99 : (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace ℕ) → (LocallyPathConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    intro h1 h2
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : LocallyPathConnectedSpace ℕ := h2
    exact («conditional_rule.product-locally-path-connected.forward» (X := X) (Y := Y) : LocallyPathConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))
  have h94 : LocallyPathConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := propLogic7 (LocallyPathConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace ℕ) h99 (fact41 branchAxiom1) (fact46 branchAxiom1)
  exact h94
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h102 : (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : T2Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h101 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic36 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h102 (fact0 branchAxiom1) (fact41 branchAxiom1)
  exact h101
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := by
  have h103 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace ℕ) → (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : TopologyByExample.LocallyArcConnectedSpace ℕ := h2
    exact («conditional_rule.product-locally-arc-connected» (X := X) (Y := Y) : TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))
  have h100 : TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := propLogic7 (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace ℕ) h103 (fact48 branchAxiom1) (fact45 branchAxiom1)
  exact h100
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h108 : (TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.fully-t4-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h107 : ¬(TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic2 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h108 (fact31 branchAxiom1)
  exact h107
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h109 : (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-fully-t4» (X := X) : TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h106 : ¬(DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic3 (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h109 (fact50 branchAxiom1)
  exact h106
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Subsingleton (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h110 : (Subsingleton (TopologyByExample.NyikosArcSpace branchAxiom1)) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : Subsingleton (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.subsingleton-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h105 : ¬(Subsingleton (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic2 (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (Subsingleton (TopologyByExample.NyikosArcSpace branchAxiom1)) h110 (fact51 branchAxiom1)
  exact h105
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
  have h111 : (((TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) → (Subsingleton (TopologyByExample.NyikosArcSpace branchAxiom1)) ∨ (Subsingleton ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    exact («conditional_rule.biconnected-product-has-subsingleton-factor» (X := X) (Y := Y) : ((TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) → (Subsingleton (TopologyByExample.NyikosArcSpace branchAxiom1)) ∨ (Subsingleton ℕ)))
  have h104 : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := propLogic76 (TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (Subsingleton (TopologyByExample.NyikosArcSpace branchAxiom1)) (Subsingleton ℕ) h111 (fact52 branchAxiom1) (fact35 branchAxiom1)
  exact h104
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
  have h113 : (TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) → (TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := (TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)
    intro h1
    let : TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))
  have h112 : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := propLogic2 (TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) h113 (fact53 branchAxiom1)
  exact h112
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace ℕ) := by
  have h116 : (TopologyByExample.StronglyConnectedSpace ℕ) → (PreconnectedSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : TopologyByExample.StronglyConnectedSpace ℕ := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace ℕ)
  have h115 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) := propLogic2 (PreconnectedSpace ℕ) (TopologyByExample.StronglyConnectedSpace ℕ) h116 (fact36 branchAxiom1)
  exact h115
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
  have h117 : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  have h119 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h119
  have h118 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h119
    exact (inferInstance))
  have h120 : ((TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (TopologyByExample.StronglyConnectedSpace ℕ)) := by
    clear * - h117 h118
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := h117
    let : Nonempty ℕ := h118
    exact («conditional_rule.product-strongly-connected» (X := X) (Y := Y) : (TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (TopologyByExample.StronglyConnectedSpace ℕ))
  have h114 : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := propLogic25 (TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.StronglyConnectedSpace ℕ) h120 (fact55 branchAxiom1)
  exact h114
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h123 : (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h122 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic28 (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h123 (fact41 branchAxiom1) (fact51 branchAxiom1)
  exact h122
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
  have h124 : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  have h126 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h126
  have h125 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h126
    exact (inferInstance))
  have h127 : ((TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ℕ)) := by
    clear * - h124 h125
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := h124
    let : Nonempty ℕ := h125
    exact («conditional_rule.product-totally-path-disconnected» (X := X) (Y := Y) : (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ℕ))
  have h121 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := propLogic33 (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace ℕ) h127 (fact57 branchAxiom1)
  exact h121
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h130 : (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h129 : ¬(TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic24 (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h130 (fact59 branchAxiom1) (fact51 branchAxiom1)
  exact h129
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
  have h131 : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  have h133 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h133
  have h132 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h133
    exact (inferInstance))
  have h134 : ((TotallyDisconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (TotallyDisconnectedSpace ℕ)) := by
    clear * - h131 h132
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := h131
    let : Nonempty ℕ := h132
    exact («conditional_rule.product-totally-disconnected» (X := X) (Y := Y) : (TotallyDisconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (TotallyDisconnectedSpace ℕ))
  have h128 : ¬(TotallyDisconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := propLogic33 (TotallyDisconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TotallyDisconnectedSpace ℕ) h134 (fact60 branchAxiom1)
  exact h128
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h137 : (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h136 : ¬(TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic2 (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h137 (fact60 branchAxiom1)
  exact h136
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
  have h138 : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  have h140 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h140
  have h139 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h140
    exact (inferInstance))
  have h141 : ((TotallySeparatedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (TotallySeparatedSpace ℕ)) := by
    clear * - h138 h139
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := h138
    let : Nonempty ℕ := h139
    exact («conditional_rule.product-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (TotallySeparatedSpace ℕ))
  have h135 : ¬(TotallySeparatedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := propLogic33 (TotallySeparatedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TotallySeparatedSpace ℕ) h141 (fact62 branchAxiom1)
  exact h135
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h144 : (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h143 : ¬(ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic24 (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h144 (fact42 branchAxiom1) (fact32 branchAxiom1)
  exact h143
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
  have h145 : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  have h147 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h147
  have h146 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h147
    exact (inferInstance))
  have h148 : ((ZeroDimensionalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (ZeroDimensionalSpace ℕ)) := by
    clear * - h145 h146
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := h145
    let : Nonempty ℕ := h146
    exact («conditional_rule.product-zero-dimensional» (X := X) (Y := Y) : (ZeroDimensionalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (ZeroDimensionalSpace ℕ))
  have h142 : ¬(ZeroDimensionalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := propLogic33 (ZeroDimensionalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (ZeroDimensionalSpace ℕ) h148 (fact64 branchAxiom1)
  exact h142
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h151 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h150 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic37 (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h151 (fact48 branchAxiom1) (fact51 branchAxiom1)
  exact h150
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
  have h152 : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  have h154 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h154
  have h153 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h154
    exact (inferInstance))
  have h155 : ((TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace ℕ)) := by
    clear * - h152 h153
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := h152
    let : Nonempty ℕ := h153
    exact («conditional_rule.product-scattered» (X := X) (Y := Y) : (TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace ℕ))
  have h149 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := propLogic33 (TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.ScatteredSpace ℕ) h155 (fact66 branchAxiom1)
  exact h149
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
  have h158 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h158
  have h157 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h158
    exact (inferInstance))
  have h159 : (((DiscreteTopology ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)))) := by
    clear * - h157
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty ℕ := h157
    exact («conditional_rule.product-discrete-first-factor» (X := X) (Y := Y) : ((DiscreteTopology ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1))))
  have h156 : ¬(DiscreteTopology ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := propLogic14 (DiscreteTopology ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) h159 (fact51 branchAxiom1)
  exact h156
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h162 : (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h161 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic3 (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h162 (fact32 branchAxiom1)
  exact h161
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
  have h163 : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  have h165 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h165
  have h164 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h165
    exact (inferInstance))
  have h166 : ((TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace ℕ)) := by
    clear * - h163 h164
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := h163
    let : Nonempty ℕ := h164
    exact («conditional_rule.product-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace ℕ))
  have h160 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := propLogic33 (TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologicalSpace.MetrizableSpace ℕ) h166 (fact69 branchAxiom1)
  exact h160
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h169 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h168 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic3 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h169 (fact69 branchAxiom1)
  exact h168
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
  have h170 : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  have h172 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h172
  have h171 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h172
    exact (inferInstance))
  have h173 : ((TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace ℕ)) := by
    clear * - h170 h171
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := h170
    let : Nonempty ℕ := h171
    exact («conditional_rule.product-completely-metrizable» (X := X) (Y := Y) : (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace ℕ))
  have h167 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := propLogic33 (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologicalSpace.IsCompletelyMetrizableSpace ℕ) h173 (fact71 branchAxiom1)
  exact h167
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := by
  have h176 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h176
  have h175 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h176
    exact (inferInstance))
  have h177 : (((TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)))) := by
    clear * - h175
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty ℕ := h175
    exact («conditional_rule.product-countably-metacompact-first-factor» (X := X) (Y := Y) : ((TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1))))
  have h174 : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) := propLogic14 (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h177 (fact30 branchAxiom1)
  exact h174
end conditionalProof6
open conditionalProof6 in
theorem conditionalWitness6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T0Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ∧ (T1Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ∧ (T2Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ∧ (T25Space ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ∧ (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ∧ (RegularSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ∧ (CompletelyRegularSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ∧ (NormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ∧ (CompletelyNormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) ∧ (LocallyConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ∧ (LocallyPathConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ∧ (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosArcSpace branchAxiom1) × (ℕ)))) :=
  ⟨(fact6 branchAxiom1), (fact10 branchAxiom1), (fact11 branchAxiom1), (fact20 branchAxiom1), (fact24 branchAxiom1), (fact26 branchAxiom1), (fact27 branchAxiom1), (fact28 branchAxiom1), (fact29 branchAxiom1), (fact33 branchAxiom1), (fact37 branchAxiom1), (fact39 branchAxiom1), (fact40 branchAxiom1), (fact44 branchAxiom1), (fact47 branchAxiom1), (fact49 branchAxiom1), (fact53 branchAxiom1), (fact54 branchAxiom1), (fact56 branchAxiom1), (fact58 branchAxiom1), (fact61 branchAxiom1), (fact63 branchAxiom1), (fact65 branchAxiom1), (fact67 branchAxiom1), (fact68 branchAxiom1), (fact70 branchAxiom1), (fact72 branchAxiom1), (fact73 branchAxiom1)⟩

namespace conditionalProof12
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.MysiorPlane := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space TopologyByExample.MysiorPlane := by
  have h3 : (T1Space TopologyByExample.MysiorPlane) → (T0Space TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : T1Space TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.MysiorPlane)
  have h2 : T0Space TopologyByExample.MysiorPlane := propLogic4 (T0Space TopologyByExample.MysiorPlane) (T1Space TopologyByExample.MysiorPlane) h3 (fact0 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h5 : (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h4 : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic5 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h5 (fact2 branchAxiom1)
  exact h4
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h6 : ((T0Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T0Space TopologyByExample.MysiorPlane) ∧ (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T0Space TopologyByExample.MysiorPlane) ∧ (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h1 : T0Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic29 (T0Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (T0Space TopologyByExample.MysiorPlane) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h6 (fact1 branchAxiom1) (fact3 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h9 : (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h8 : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic4 (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h9 (fact5 branchAxiom1)
  exact h8
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h10 : ((T1Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T1Space TopologyByExample.MysiorPlane) ∧ (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T1Space TopologyByExample.MysiorPlane) ∧ (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h7 : T1Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic29 (T1Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (T1Space TopologyByExample.MysiorPlane) (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h10 (fact0 branchAxiom1) (fact6 branchAxiom1)
  exact h7
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace TopologyByExample.MysiorPlane := inferInstance
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace TopologyByExample.MysiorPlane := by
  have h14 : (ZeroDimensionalSpace TopologyByExample.MysiorPlane) → (T0Space TopologyByExample.MysiorPlane) → (TotallySeparatedSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1 h2
    let : ZeroDimensionalSpace TopologyByExample.MysiorPlane := h1
    let : T0Space TopologyByExample.MysiorPlane := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace TopologyByExample.MysiorPlane)
  have h13 : TotallySeparatedSpace TopologyByExample.MysiorPlane := propLogic51 (T0Space TopologyByExample.MysiorPlane) (TotallySeparatedSpace TopologyByExample.MysiorPlane) (ZeroDimensionalSpace TopologyByExample.MysiorPlane) h14 (fact8 branchAxiom1) (fact1 branchAxiom1)
  exact h13
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.MysiorPlane := by
  have h15 : (TotallySeparatedSpace TopologyByExample.MysiorPlane) → (T2Space TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : TotallySeparatedSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space TopologyByExample.MysiorPlane)
  have h12 : T2Space TopologyByExample.MysiorPlane := propLogic4 (T2Space TopologyByExample.MysiorPlane) (TotallySeparatedSpace TopologyByExample.MysiorPlane) h15 (fact9 branchAxiom1)
  exact h12
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h16 : ((T2Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T2Space TopologyByExample.MysiorPlane) ∧ (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T2Space TopologyByExample.MysiorPlane) ∧ (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h11 : T2Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic29 (T2Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (T2Space TopologyByExample.MysiorPlane) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h16 (fact10 branchAxiom1) (fact5 branchAxiom1)
  exact h11
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space TopologyByExample.MysiorPlane := by
  have h19 : (TotallySeparatedSpace TopologyByExample.MysiorPlane) → (T25Space TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : TotallySeparatedSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.totally-separated-implies-urysohn» (X := X) : T25Space TopologyByExample.MysiorPlane)
  have h18 : T25Space TopologyByExample.MysiorPlane := propLogic5 (TotallySeparatedSpace TopologyByExample.MysiorPlane) (T25Space TopologyByExample.MysiorPlane) h19 (fact9 branchAxiom1)
  exact h18
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h22 : (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := X) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h21 : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic7 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h22 (fact5 branchAxiom1) (fact13 branchAxiom1)
  exact h21
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h23 : (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.t0-regular-implies-urysohn» (X := X) : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h20 : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic19 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h23 (fact3 branchAxiom1) (fact14 branchAxiom1)
  exact h20
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h24 : ((T25Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T25Space TopologyByExample.MysiorPlane) ∧ (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-urysohn» (X := X) (Y := Y) : (T25Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T25Space TopologyByExample.MysiorPlane) ∧ (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h17 : T25Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic29 (T25Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (T25Space TopologyByExample.MysiorPlane) (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h24 (fact12 branchAxiom1) (fact15 branchAxiom1)
  exact h17
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace TopologyByExample.MysiorPlane := by
  have h28 : (ZeroDimensionalSpace TopologyByExample.MysiorPlane) → (CompletelyRegularSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : ZeroDimensionalSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.MysiorPlane)
  have h27 : CompletelyRegularSpace TopologyByExample.MysiorPlane := propLogic4 (CompletelyRegularSpace TopologyByExample.MysiorPlane) (ZeroDimensionalSpace TopologyByExample.MysiorPlane) h28 (fact8 branchAxiom1)
  exact h27
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MysiorPlane := by
  have h29 : (CompletelyRegularSpace TopologyByExample.MysiorPlane) → (T0Space TopologyByExample.MysiorPlane) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1 h2
    let : CompletelyRegularSpace TopologyByExample.MysiorPlane := h1
    let : T0Space TopologyByExample.MysiorPlane := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MysiorPlane)
  have h26 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MysiorPlane := propLogic43 (CompletelyRegularSpace TopologyByExample.MysiorPlane) (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MysiorPlane) (T0Space TopologyByExample.MysiorPlane) h29 (fact17 branchAxiom1) (fact1 branchAxiom1)
  exact h26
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
  have h31 : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic4 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h32 (fact19 branchAxiom1)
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
  have h30 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic43 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h33 (fact20 branchAxiom1) (fact3 branchAxiom1)
  exact h30
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h34 : ((TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MysiorPlane) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-functionally-hausdorff» (X := X) (Y := Y) : (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MysiorPlane) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h25 : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic29 (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MysiorPlane) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h34 (fact18 branchAxiom1) (fact21 branchAxiom1)
  exact h25
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace TopologyByExample.MysiorPlane := by
  have h37 : (CompletelyRegularSpace TopologyByExample.MysiorPlane) → (RegularSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : CompletelyRegularSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace TopologyByExample.MysiorPlane)
  have h36 : RegularSpace TopologyByExample.MysiorPlane := propLogic5 (CompletelyRegularSpace TopologyByExample.MysiorPlane) (RegularSpace TopologyByExample.MysiorPlane) h37 (fact17 branchAxiom1)
  exact h36
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h38 : ((RegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (RegularSpace TopologyByExample.MysiorPlane) ∧ (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-regular» (X := X) (Y := Y) : (RegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (RegularSpace TopologyByExample.MysiorPlane) ∧ (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h35 : RegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic29 (RegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (RegularSpace TopologyByExample.MysiorPlane) (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h38 (fact23 branchAxiom1) (fact14 branchAxiom1)
  exact h35
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h40 : ((CompletelyRegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CompletelyRegularSpace TopologyByExample.MysiorPlane) ∧ (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CompletelyRegularSpace TopologyByExample.MysiorPlane) ∧ (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h39 : CompletelyRegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic29 (CompletelyRegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (CompletelyRegularSpace TopologyByExample.MysiorPlane) (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h40 (fact17 branchAxiom1) (fact20 branchAxiom1)
  exact h39
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(NormalSpace TopologyByExample.MysiorPlane) := TopologyByExample.MysiorPlane.not_normalSpace
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(NormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h42 : ((NormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (NormalSpace TopologyByExample.MysiorPlane) ∧ (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-normal» (X := X) (Y := Y) : (NormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (NormalSpace TopologyByExample.MysiorPlane) ∧ (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h41 : ¬(NormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic33 (NormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (NormalSpace TopologyByExample.MysiorPlane) (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h42 (fact26 branchAxiom1)
  exact h41
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace TopologyByExample.MysiorPlane) := by
  have h45 : (CompletelyNormalSpace TopologyByExample.MysiorPlane) → (NormalSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : CompletelyNormalSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace TopologyByExample.MysiorPlane)
  have h44 : ¬(CompletelyNormalSpace TopologyByExample.MysiorPlane) := propLogic3 (CompletelyNormalSpace TopologyByExample.MysiorPlane) (NormalSpace TopologyByExample.MysiorPlane) h45 (fact26 branchAxiom1)
  exact h44
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h46 : ((CompletelyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CompletelyNormalSpace TopologyByExample.MysiorPlane) ∧ (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-completely-normal» (X := X) (Y := Y) : (CompletelyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CompletelyNormalSpace TopologyByExample.MysiorPlane) ∧ (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h43 : ¬(CompletelyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic33 (CompletelyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (CompletelyNormalSpace TopologyByExample.MysiorPlane) (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h46 (fact28 branchAxiom1)
  exact h43
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MysiorPlane) := TopologyByExample.MysiorPlane.not_countablyParacompactSpace
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.MysiorPlane) := by
  have h49 : (PerfectlyNormalSpace TopologyByExample.MysiorPlane) → (TopologyByExample.CountablyParacompactSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : PerfectlyNormalSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace TopologyByExample.MysiorPlane)
  have h48 : ¬(PerfectlyNormalSpace TopologyByExample.MysiorPlane) := propLogic2 (TopologyByExample.CountablyParacompactSpace TopologyByExample.MysiorPlane) (PerfectlyNormalSpace TopologyByExample.MysiorPlane) h49 (fact30 branchAxiom1)
  exact h48
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h50 : ((PerfectlyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (PerfectlyNormalSpace TopologyByExample.MysiorPlane) ∧ (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-perfectly-normal» (X := X) (Y := Y) : (PerfectlyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (PerfectlyNormalSpace TopologyByExample.MysiorPlane) ∧ (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h47 : ¬(PerfectlyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic33 (PerfectlyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (PerfectlyNormalSpace TopologyByExample.MysiorPlane) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h50 (fact31 branchAxiom1)
  exact h47
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h52 : Nonempty TopologyByExample.MysiorPlane := inferInstance
  have h53 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  have h54 : (((PreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False)) := by
    clear * - h52 h53
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let : Nonempty TopologyByExample.MysiorPlane := h52
    let : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := h53
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False))
  have h51 : ¬(PreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic32 (PreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h54
  exact h51
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h56 : Nonempty TopologyByExample.MysiorPlane := inferInstance
  have h57 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  have h58 : (((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False)) := by
    clear * - h56 h57
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let : Nonempty TopologyByExample.MysiorPlane := h56
    let : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := h57
    exact («conditional_rule.sum-not-path-connected» (X := X) (Y := Y) : ((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False))
  have h55 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic32 (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h58
  exact h55
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h60 : (TopologyByExample.ArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := (TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)
    intro h1
    let : TopologyByExample.ArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h59 : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic3 (TopologyByExample.ArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h60 (fact34 branchAxiom1)
  exact h59
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace TopologyByExample.MysiorPlane) := by
  have h63 : (LocallyConnectedSpace TopologyByExample.MysiorPlane) → (ZeroDimensionalSpace TopologyByExample.MysiorPlane) → (PerfectlyNormalSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1 h2
    let : LocallyConnectedSpace TopologyByExample.MysiorPlane := h1
    let : ZeroDimensionalSpace TopologyByExample.MysiorPlane := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.MysiorPlane)
  have h62 : ¬(LocallyConnectedSpace TopologyByExample.MysiorPlane) := propLogic44 (LocallyConnectedSpace TopologyByExample.MysiorPlane) (PerfectlyNormalSpace TopologyByExample.MysiorPlane) (ZeroDimensionalSpace TopologyByExample.MysiorPlane) h63 (fact8 branchAxiom1) (fact31 branchAxiom1)
  exact h62
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h64 : ((LocallyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (LocallyConnectedSpace TopologyByExample.MysiorPlane) ∧ (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-locally-connected» (X := X) (Y := Y) : (LocallyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (LocallyConnectedSpace TopologyByExample.MysiorPlane) ∧ (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h61 : ¬(LocallyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic33 (LocallyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (LocallyConnectedSpace TopologyByExample.MysiorPlane) (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h64 (fact36 branchAxiom1)
  exact h61
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace TopologyByExample.MysiorPlane) := by
  have h67 : (LocallyPathConnectedSpace TopologyByExample.MysiorPlane) → (LocallyConnectedSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : LocallyPathConnectedSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.MysiorPlane)
  have h66 : ¬(LocallyPathConnectedSpace TopologyByExample.MysiorPlane) := propLogic2 (LocallyConnectedSpace TopologyByExample.MysiorPlane) (LocallyPathConnectedSpace TopologyByExample.MysiorPlane) h67 (fact36 branchAxiom1)
  exact h66
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h68 : ((LocallyPathConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (LocallyPathConnectedSpace TopologyByExample.MysiorPlane) ∧ (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-locally-path-connected» (X := X) (Y := Y) : (LocallyPathConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (LocallyPathConnectedSpace TopologyByExample.MysiorPlane) ∧ (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h65 : ¬(LocallyPathConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic33 (LocallyPathConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (LocallyPathConnectedSpace TopologyByExample.MysiorPlane) (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h68 (fact38 branchAxiom1)
  exact h65
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace TopologyByExample.MysiorPlane := inferInstance
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.MysiorPlane) := TopologyByExample.MysiorPlane.not_discreteTopology
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MysiorPlane) := by
  have h71 : (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MysiorPlane) → (TopologyByExample.ScatteredSpace TopologyByExample.MysiorPlane) → (DiscreteTopology TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MysiorPlane := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.MysiorPlane := h2
    exact («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.MysiorPlane)
  have h70 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MysiorPlane) := propLogic45 (DiscreteTopology TopologyByExample.MysiorPlane) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MysiorPlane) (TopologyByExample.ScatteredSpace TopologyByExample.MysiorPlane) h71 (fact40 branchAxiom1) (fact41 branchAxiom1)
  exact h70
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h72 : ((TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MysiorPlane) ∧ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-locally-arc-connected» (X := X) (Y := Y) : (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MysiorPlane) ∧ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h69 : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic33 (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MysiorPlane) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h72 (fact42 branchAxiom1)
  exact h69
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h74 : (TopologyByExample.BiconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (PreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := (TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)
    intro h1
    let : TopologyByExample.BiconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := h1
    exact («conditional_rule.biconnected-implies-connected» (X := X) : PreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h73 : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic3 (TopologyByExample.BiconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (PreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h74 (fact33 branchAxiom1)
  exact h73
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h76 : (TopologyByExample.HasDispersionPoint ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (TopologyByExample.BiconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := (TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)
    intro h1
    let : TopologyByExample.HasDispersionPoint ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h75 : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic2 (TopologyByExample.BiconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.HasDispersionPoint ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h76 (fact44 branchAxiom1)
  exact h75
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h78 : Nonempty TopologyByExample.MysiorPlane := inferInstance
  have h79 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  have h80 : (((TopologyByExample.StronglyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False)) := by
    clear * - h78 h79
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let : Nonempty TopologyByExample.MysiorPlane := h78
    let : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := h79
    exact («conditional_rule.sum-not-strongly-connected» (X := X) (Y := Y) : ((TopologyByExample.StronglyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False))
  have h77 : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic32 (TopologyByExample.StronglyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h80
  exact h77
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace TopologyByExample.MysiorPlane := by
  have h84 : (TopologyByExample.ScatteredSpace TopologyByExample.MysiorPlane) → (T1Space TopologyByExample.MysiorPlane) → (TotallyDisconnectedSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.MysiorPlane := h1
    let : T1Space TopologyByExample.MysiorPlane := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.MysiorPlane)
  have h83 : TotallyDisconnectedSpace TopologyByExample.MysiorPlane := propLogic50 (TopologyByExample.ScatteredSpace TopologyByExample.MysiorPlane) (T1Space TopologyByExample.MysiorPlane) (TotallyDisconnectedSpace TopologyByExample.MysiorPlane) h84 (fact40 branchAxiom1) (fact0 branchAxiom1)
  exact h83
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MysiorPlane := by
  have h85 : (TotallyDisconnectedSpace TopologyByExample.MysiorPlane) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MysiorPlane)
  have h82 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MysiorPlane := propLogic5 (TotallyDisconnectedSpace TopologyByExample.MysiorPlane) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MysiorPlane) h85 (fact47 branchAxiom1)
  exact h82
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h88 : (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h87 : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic50 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h88 (fact2 branchAxiom1) (fact6 branchAxiom1)
  exact h87
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h89 : (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h86 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic5 (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h89 (fact49 branchAxiom1)
  exact h86
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h90 : ((TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MysiorPlane) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-totally-path-disconnected» (X := X) (Y := Y) : (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MysiorPlane) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h81 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic29 (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MysiorPlane) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h90 (fact48 branchAxiom1) (fact50 branchAxiom1)
  exact h81
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h92 : ((TotallyDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TotallyDisconnectedSpace TopologyByExample.MysiorPlane) ∧ (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-totally-disconnected» (X := X) (Y := Y) : (TotallyDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TotallyDisconnectedSpace TopologyByExample.MysiorPlane) ∧ (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h91 : TotallyDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic29 (TotallyDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TotallyDisconnectedSpace TopologyByExample.MysiorPlane) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h92 (fact47 branchAxiom1) (fact49 branchAxiom1)
  exact h91
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h95 : (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h94 : TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic51 (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h95 (fact19 branchAxiom1) (fact3 branchAxiom1)
  exact h94
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h96 : ((TotallySeparatedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TotallySeparatedSpace TopologyByExample.MysiorPlane) ∧ (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TotallySeparatedSpace TopologyByExample.MysiorPlane) ∧ (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h93 : TotallySeparatedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic29 (TotallySeparatedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TotallySeparatedSpace TopologyByExample.MysiorPlane) (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h96 (fact9 branchAxiom1) (fact53 branchAxiom1)
  exact h93
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h98 : ((ZeroDimensionalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (ZeroDimensionalSpace TopologyByExample.MysiorPlane) ∧ (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-zero-dimensional» (X := X) (Y := Y) : (ZeroDimensionalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (ZeroDimensionalSpace TopologyByExample.MysiorPlane) ∧ (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h97 : ZeroDimensionalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic29 (ZeroDimensionalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (ZeroDimensionalSpace TopologyByExample.MysiorPlane) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h98 (fact8 branchAxiom1) (fact19 branchAxiom1)
  exact h97
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h100 : ((TopologyByExample.ScatteredSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.MysiorPlane) ∧ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-scattered» (X := X) (Y := Y) : (TopologyByExample.ScatteredSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.MysiorPlane) ∧ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h99 : TopologyByExample.ScatteredSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic29 (TopologyByExample.ScatteredSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.ScatteredSpace TopologyByExample.MysiorPlane) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h100 (fact40 branchAxiom1) (fact2 branchAxiom1)
  exact h99
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h102 : ((DiscreteTopology ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (DiscreteTopology TopologyByExample.MysiorPlane) ∧ (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (DiscreteTopology TopologyByExample.MysiorPlane) ∧ (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h101 : ¬(DiscreteTopology ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic33 (DiscreteTopology ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (DiscreteTopology TopologyByExample.MysiorPlane) (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) h102 (fact41 branchAxiom1)
  exact h101
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane) := by
  have h105 : (TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane) → (PerfectlyNormalSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.MysiorPlane)
  have h104 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane) := propLogic3 (TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane) (PerfectlyNormalSpace TopologyByExample.MysiorPlane) h105 (fact31 branchAxiom1)
  exact h104
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h106 : ((TopologicalSpace.MetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h103 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic33 (TopologicalSpace.MetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h106 (fact58 branchAxiom1)
  exact h103
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MysiorPlane) := by
  have h109 : (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MysiorPlane) → (TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane)
  have h108 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MysiorPlane) := propLogic3 (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MysiorPlane) (TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane) h109 (fact58 branchAxiom1)
  exact h108
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h110 : ((TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MysiorPlane) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-completely-metrizable» (X := X) (Y := Y) : (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MysiorPlane) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h107 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic33 (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MysiorPlane) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h110 (fact60 branchAxiom1)
  exact h107
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by exact TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace _ _
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h112 : ((TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.CountablyMetacompactSpace TopologyByExample.MysiorPlane) ∧ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-countably-metacompact» (X := X) (Y := Y) : (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.CountablyMetacompactSpace TopologyByExample.MysiorPlane) ∧ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h111 : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic25 (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.CountablyMetacompactSpace TopologyByExample.MysiorPlane) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h112 (fact62 branchAxiom1)
  exact h111
end conditionalProof12
open conditionalProof12 in
theorem conditionalWitness12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T0Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T1Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T2Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T25Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (RegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (CompletelyRegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(NormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TotallyDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TotallySeparatedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (ZeroDimensionalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(DiscreteTopology ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  ⟨(fact4 branchAxiom1), (fact7 branchAxiom1), (fact11 branchAxiom1), (fact16 branchAxiom1), (fact22 branchAxiom1), (fact24 branchAxiom1), (fact25 branchAxiom1), (fact27 branchAxiom1), (fact29 branchAxiom1), (fact32 branchAxiom1), (fact33 branchAxiom1), (fact34 branchAxiom1), (fact35 branchAxiom1), (fact37 branchAxiom1), (fact39 branchAxiom1), (fact43 branchAxiom1), (fact44 branchAxiom1), (fact45 branchAxiom1), (fact46 branchAxiom1), (fact51 branchAxiom1), (fact52 branchAxiom1), (fact54 branchAxiom1), (fact55 branchAxiom1), (fact56 branchAxiom1), (fact57 branchAxiom1), (fact59 branchAxiom1), (fact61 branchAxiom1), (fact63 branchAxiom1)⟩

namespace conditionalProof17
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : IndiscreteTopology (WithTopology Bool ⊤) := by
  have h4 : IndiscreteTopology (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
  exact h4
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Subsingleton (WithTopology Bool ⊤)) := by
  have h6 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h6
  have h5 : ¬(Subsingleton (WithTopology Bool ⊤)) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h6
    exact (not_subsingleton X))
  exact h5
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space (WithTopology Bool ⊤)) := by
  have h7 : (IndiscreteTopology (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) → (Subsingleton (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    let : T0Space (WithTopology Bool ⊤) := h2
    exact («conditional_rule.indiscrete-t0-implies-subsingleton» (X := X) : Subsingleton (WithTopology Bool ⊤))
  have h3 : ¬(T0Space (WithTopology Bool ⊤)) := propLogic24 (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) h7 (fact0 branchAxiom1) (fact1 branchAxiom1)
  exact h3
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space (ℕ × WithTopology Bool ⊤)) := by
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
  have h2 : ¬(T0Space (ℕ × WithTopology Bool ⊤)) := propLogic77 (T0Space (WithTopology Bool ⊤)) (T0Space ℕ) (T0Space (ℕ × WithTopology Bool ⊤)) h12 (fact2 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h13 : ((T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T0Space (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T0Space (ℕ × WithTopology Bool ⊤)))
  have h1 : ¬(T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic25 (T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (ℕ × WithTopology Bool ⊤)) h13 (fact3 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (WithTopology Bool ⊤)) := by
  have h17 : (T1Space (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : T1Space (WithTopology Bool ⊤) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (WithTopology Bool ⊤))
  have h16 : ¬(T1Space (WithTopology Bool ⊤)) := propLogic2 (T0Space (WithTopology Bool ⊤)) (T1Space (WithTopology Bool ⊤)) h17 (fact2 branchAxiom1)
  exact h16
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (ℕ × WithTopology Bool ⊤)) := by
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
  have h15 : ¬(T1Space (ℕ × WithTopology Bool ⊤)) := propLogic77 (T1Space (WithTopology Bool ⊤)) (T1Space ℕ) (T1Space (ℕ × WithTopology Bool ⊤)) h22 (fact5 branchAxiom1)
  exact h15
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h23 : ((T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T1Space (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T1Space (ℕ × WithTopology Bool ⊤)))
  have h14 : ¬(T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic25 (T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T1Space (ℕ × WithTopology Bool ⊤)) h23 (fact6 branchAxiom1)
  exact h14
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) := by
  have h28 : (IndiscreteTopology (WithTopology Bool ⊤)) → (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤))
  have h27 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) := propLogic5 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) h28 (fact0 branchAxiom1)
  exact h27
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Countable (WithTopology Bool ⊤) := inferInstance
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) := by
  have h30 : (Countable (WithTopology Bool ⊤)) → (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) → (Subsingleton (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : Countable (WithTopology Bool ⊤) := h1
    let : TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.countable-arc-connected-implies-subsingleton» (X := X) : Subsingleton (WithTopology Bool ⊤))
  have h29 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) := propLogic27 (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) (Countable (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) h30 (fact9 branchAxiom1) (fact1 branchAxiom1)
  exact h29
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (WithTopology Bool ⊤)) := by
  have h31 : (T2Space (WithTopology Bool ⊤)) → (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) → (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : T2Space (WithTopology Bool ⊤) := h1
    let : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤))
  have h26 : ¬(T2Space (WithTopology Bool ⊤)) := propLogic28 (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) (T2Space (WithTopology Bool ⊤)) h31 (fact8 branchAxiom1) (fact10 branchAxiom1)
  exact h26
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (ℕ × WithTopology Bool ⊤)) := by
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
  have h25 : ¬(T2Space (ℕ × WithTopology Bool ⊤)) := propLogic77 (T2Space (WithTopology Bool ⊤)) (T2Space ℕ) (T2Space (ℕ × WithTopology Bool ⊤)) h36 (fact11 branchAxiom1)
  exact h25
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h37 : ((T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T2Space (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T2Space (ℕ × WithTopology Bool ⊤)))
  have h24 : ¬(T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic25 (T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (ℕ × WithTopology Bool ⊤)) h37 (fact12 branchAxiom1)
  exact h24
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (WithTopology Bool ⊤)) := by
  have h41 : (T25Space (WithTopology Bool ⊤)) → (T2Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : T25Space (WithTopology Bool ⊤) := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space (WithTopology Bool ⊤))
  have h40 : ¬(T25Space (WithTopology Bool ⊤)) := propLogic2 (T2Space (WithTopology Bool ⊤)) (T25Space (WithTopology Bool ⊤)) h41 (fact11 branchAxiom1)
  exact h40
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (ℕ × WithTopology Bool ⊤)) := by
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
  have h39 : ¬(T25Space (ℕ × WithTopology Bool ⊤)) := propLogic77 (T25Space (WithTopology Bool ⊤)) (T25Space ℕ) (T25Space (ℕ × WithTopology Bool ⊤)) h46 (fact14 branchAxiom1)
  exact h39
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h47 : ((T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T25Space (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-urysohn» (X := X) (Y := Y) : (T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T25Space (ℕ × WithTopology Bool ⊤)))
  have h38 : ¬(T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic25 (T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T25Space (ℕ × WithTopology Bool ⊤)) h47 (fact15 branchAxiom1)
  exact h38
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreirreducibleSpace (WithTopology Bool ⊤) := by
  have h53 : (IndiscreteTopology (WithTopology Bool ⊤)) → (PreirreducibleSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-hyperconnected» (X := X) : PreirreducibleSpace (WithTopology Bool ⊤))
  have h52 : PreirreducibleSpace (WithTopology Bool ⊤) := propLogic4 (PreirreducibleSpace (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) h53 (fact0 branchAxiom1)
  exact h52
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) := by
  have h54 : (PreirreducibleSpace (WithTopology Bool ⊤)) → (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : PreirreducibleSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤))
  have h51 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) := propLogic5 (PreirreducibleSpace (WithTopology Bool ⊤)) (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) h54 (fact17 branchAxiom1)
  exact h51
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) := by
  have h55 : (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) → (TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) → (Subsingleton (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton (WithTopology Bool ⊤))
  have h50 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) := propLogic27 (TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) h55 (fact18 branchAxiom1) (fact1 branchAxiom1)
  exact h50
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)) := by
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
  have h49 : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)) := propLogic77 (TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) (TopologyByExample.FunctionallyHausdorffSpace ℕ) (TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)) h60 (fact19 branchAxiom1)
  exact h49
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h61 : ((TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-functionally-hausdorff» (X := X) (Y := Y) : (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)))
  have h48 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic25 (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)) h61 (fact20 branchAxiom1)
  exact h48
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h64 : (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := X) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h63 : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic7 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h64 (fact22 branchAxiom1) (fact23 branchAxiom1)
  exact h63
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : DiscreteTopology ℕ := by
  have h68 : DiscreteTopology ℕ := (by
    let X := ℕ
    exact (inferInstance))
  exact h68
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace ℕ := by
  have h69 : (DiscreteTopology ℕ) → (TopologicalSpace.MetrizableSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : DiscreteTopology ℕ := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace ℕ)
  have h67 : TopologicalSpace.MetrizableSpace ℕ := propLogic5 (DiscreteTopology ℕ) (TopologicalSpace.MetrizableSpace ℕ) h69 (fact25 branchAxiom1)
  exact h67
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ℕ := by
  have h70 : (TopologicalSpace.MetrizableSpace ℕ) → (RegularSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℕ := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace ℕ)
  have h66 : RegularSpace ℕ := propLogic5 (TopologicalSpace.MetrizableSpace ℕ) (RegularSpace ℕ) h70 (fact26 branchAxiom1)
  exact h66
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (WithTopology Bool ⊤) := by
  have h74 : (IndiscreteTopology (WithTopology Bool ⊤)) → (ZeroDimensionalSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace (WithTopology Bool ⊤))
  have h73 : ZeroDimensionalSpace (WithTopology Bool ⊤) := propLogic5 (IndiscreteTopology (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) h74 (fact0 branchAxiom1)
  exact h73
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (WithTopology Bool ⊤) := by
  have h75 : (ZeroDimensionalSpace (WithTopology Bool ⊤)) → (CompletelyRegularSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : ZeroDimensionalSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace (WithTopology Bool ⊤))
  have h72 : CompletelyRegularSpace (WithTopology Bool ⊤) := propLogic4 (CompletelyRegularSpace (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) h75 (fact28 branchAxiom1)
  exact h72
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (WithTopology Bool ⊤) := by
  have h76 : (CompletelyRegularSpace (WithTopology Bool ⊤)) → (RegularSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : CompletelyRegularSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (WithTopology Bool ⊤))
  have h71 : RegularSpace (WithTopology Bool ⊤) := propLogic5 (CompletelyRegularSpace (WithTopology Bool ⊤)) (RegularSpace (WithTopology Bool ⊤)) h76 (fact29 branchAxiom1)
  exact h71
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (ℕ × WithTopology Bool ⊤) := by
  have h77 : (RegularSpace ℕ) → (RegularSpace (WithTopology Bool ⊤)) → (RegularSpace (ℕ × WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : RegularSpace ℕ := h1
    let : RegularSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.product-regular.forward» (X := X) (Y := Y) : RegularSpace (ℕ × WithTopology Bool ⊤))
  have h65 : RegularSpace (ℕ × WithTopology Bool ⊤) := propLogic19 (RegularSpace (WithTopology Bool ⊤)) (RegularSpace ℕ) (RegularSpace (ℕ × WithTopology Bool ⊤)) h77 (fact27 branchAxiom1) (fact30 branchAxiom1)
  exact h65
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := by
  have h78 : ((RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (RegularSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-regular» (X := X) (Y := Y) : (RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (RegularSpace (ℕ × WithTopology Bool ⊤)))
  have h62 : RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := propLogic29 (RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (RegularSpace (ℕ × WithTopology Bool ⊤)) h78 (fact24 branchAxiom1) (fact31 branchAxiom1)
  exact h62
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h81 : (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h80 : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic4 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h81 (fact33 branchAxiom1)
  exact h80
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ℕ := by
  have h85 : (DiscreteTopology ℕ) → (ZeroDimensionalSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : DiscreteTopology ℕ := h1
    exact («conditional_rule.discrete-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace ℕ)
  have h84 : ZeroDimensionalSpace ℕ := propLogic5 (DiscreteTopology ℕ) (ZeroDimensionalSpace ℕ) h85 (fact25 branchAxiom1)
  exact h84
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ℕ := by
  have h86 : (ZeroDimensionalSpace ℕ) → (CompletelyRegularSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : ZeroDimensionalSpace ℕ := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace ℕ)
  have h83 : CompletelyRegularSpace ℕ := propLogic4 (CompletelyRegularSpace ℕ) (ZeroDimensionalSpace ℕ) h86 (fact35 branchAxiom1)
  exact h83
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (ℕ × WithTopology Bool ⊤) := by
  have h87 : (CompletelyRegularSpace ℕ) → (CompletelyRegularSpace (WithTopology Bool ⊤)) → (CompletelyRegularSpace (ℕ × WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : CompletelyRegularSpace ℕ := h1
    let : CompletelyRegularSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.product-completely-regular.forward» (X := X) (Y := Y) : CompletelyRegularSpace (ℕ × WithTopology Bool ⊤))
  have h82 : CompletelyRegularSpace (ℕ × WithTopology Bool ⊤) := propLogic19 (CompletelyRegularSpace (WithTopology Bool ⊤)) (CompletelyRegularSpace ℕ) (CompletelyRegularSpace (ℕ × WithTopology Bool ⊤)) h87 (fact36 branchAxiom1) (fact29 branchAxiom1)
  exact h82
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := by
  have h88 : ((CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (CompletelyRegularSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (CompletelyRegularSpace (ℕ × WithTopology Bool ⊤)))
  have h79 : CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := propLogic29 (CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (CompletelyRegularSpace (ℕ × WithTopology Bool ⊤)) h88 (fact34 branchAxiom1) (fact37 branchAxiom1)
  exact h79
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h91 : (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h90 : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic5 (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h91 (fact39 branchAxiom1)
  exact h90
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) := by
  have h95 : (IndiscreteTopology (WithTopology Bool ⊤)) → (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤))
  have h94 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) := propLogic5 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) h95 (fact0 branchAxiom1)
  exact h94
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (WithTopology Bool ⊤) := by
  have h96 : (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) → (NormalSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.ultraconnected-implies-normal» (X := X) : NormalSpace (WithTopology Bool ⊤))
  have h93 : NormalSpace (WithTopology Bool ⊤) := propLogic4 (NormalSpace (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) h96 (fact41 branchAxiom1)
  exact h93
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (ℕ × WithTopology Bool ⊤) := by
  have h98 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h98
  have h97 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h98
    exact (inferInstance))
  have h99 : (((DiscreteTopology ℕ) → (NormalSpace (WithTopology Bool ⊤)) → (NormalSpace (ℕ × WithTopology Bool ⊤))) ∧ ((DiscreteTopology ℕ) → (NormalSpace (ℕ × WithTopology Bool ⊤)) → (NormalSpace (WithTopology Bool ⊤)))) := by
    clear * - h97
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℕ := h97
    exact («conditional_rule.product-with-discrete-first-factor-normal» (X := X) (Y := Y) : ((DiscreteTopology ℕ) → (NormalSpace (WithTopology Bool ⊤)) → (NormalSpace (ℕ × WithTopology Bool ⊤))) ∧ ((DiscreteTopology ℕ) → (NormalSpace (ℕ × WithTopology Bool ⊤)) → (NormalSpace (WithTopology Bool ⊤))))
  have h92 : NormalSpace (ℕ × WithTopology Bool ⊤) := propLogic10 (DiscreteTopology ℕ) (NormalSpace (WithTopology Bool ⊤)) (NormalSpace (ℕ × WithTopology Bool ⊤)) h99 (fact25 branchAxiom1) (fact42 branchAxiom1)
  exact h92
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := by
  have h100 : ((NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (NormalSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-normal» (X := X) (Y := Y) : (NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (NormalSpace (ℕ × WithTopology Bool ⊤)))
  have h89 : NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := propLogic29 (NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (NormalSpace (ℕ × WithTopology Bool ⊤)) h100 (fact40 branchAxiom1) (fact43 branchAxiom1)
  exact h89
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace (WithTopology Bool ⊤) := by
  have h105 : (IndiscreteTopology (WithTopology Bool ⊤)) → (PerfectlyNormalSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-perfectly-normal» (X := X) : PerfectlyNormalSpace (WithTopology Bool ⊤))
  have h104 : PerfectlyNormalSpace (WithTopology Bool ⊤) := propLogic5 (IndiscreteTopology (WithTopology Bool ⊤)) (PerfectlyNormalSpace (WithTopology Bool ⊤)) h105 (fact0 branchAxiom1)
  exact h104
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (WithTopology Bool ⊤) := by
  have h106 : (PerfectlyNormalSpace (WithTopology Bool ⊤)) → (CompletelyNormalSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : PerfectlyNormalSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace (WithTopology Bool ⊤))
  have h103 : CompletelyNormalSpace (WithTopology Bool ⊤) := propLogic4 (CompletelyNormalSpace (WithTopology Bool ⊤)) (PerfectlyNormalSpace (WithTopology Bool ⊤)) h106 (fact45 branchAxiom1)
  exact h103
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (ℕ × WithTopology Bool ⊤) := by
  have h108 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h108
  have h107 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h108
    exact (inferInstance))
  have h109 : (((DiscreteTopology ℕ) → (CompletelyNormalSpace (WithTopology Bool ⊤)) → (CompletelyNormalSpace (ℕ × WithTopology Bool ⊤))) ∧ ((DiscreteTopology ℕ) → (CompletelyNormalSpace (ℕ × WithTopology Bool ⊤)) → (CompletelyNormalSpace (WithTopology Bool ⊤)))) := by
    clear * - h107
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℕ := h107
    exact («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := X) (Y := Y) : ((DiscreteTopology ℕ) → (CompletelyNormalSpace (WithTopology Bool ⊤)) → (CompletelyNormalSpace (ℕ × WithTopology Bool ⊤))) ∧ ((DiscreteTopology ℕ) → (CompletelyNormalSpace (ℕ × WithTopology Bool ⊤)) → (CompletelyNormalSpace (WithTopology Bool ⊤))))
  have h102 : CompletelyNormalSpace (ℕ × WithTopology Bool ⊤) := propLogic12 (CompletelyNormalSpace (WithTopology Bool ⊤)) (CompletelyNormalSpace (ℕ × WithTopology Bool ⊤)) (DiscreteTopology ℕ) h109 (fact25 branchAxiom1) (fact46 branchAxiom1)
  exact h102
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := by
  have h110 : ((CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (CompletelyNormalSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-completely-normal» (X := X) (Y := Y) : (CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (CompletelyNormalSpace (ℕ × WithTopology Bool ⊤)))
  have h101 : CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := propLogic29 (CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (CompletelyNormalSpace (ℕ × WithTopology Bool ⊤)) h110 (fact39 branchAxiom1) (fact47 branchAxiom1)
  exact h101
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by exact TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace _ _
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h114 : (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h113 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic2 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h114 (fact49 branchAxiom1)
  exact h113
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h115 : (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h112 : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic2 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h115 (fact50 branchAxiom1)
  exact h112
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h116 : ((PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (PerfectlyNormalSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-perfectly-normal» (X := X) (Y := Y) : (PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (PerfectlyNormalSpace (ℕ × WithTopology Bool ⊤)))
  have h111 : ¬(PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic33 (PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (ℕ × WithTopology Bool ⊤)) h116 (fact51 branchAxiom1)
  exact h111
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h118 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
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
  have h124 : (((PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → False)) := by
    clear * - h118 h119
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    let : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := h118
    let : Nonempty (ℕ × WithTopology Bool ⊤) := h119
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → False))
  have h117 : ¬(PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic32 (PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) h124
  exact h117
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h126 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  have h129 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h129
  have h128 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h129
    exact (inferInstance))
  let : Nonempty ℕ := h128
  have h131 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h131
  have h130 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h131
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h130
  have h127 : Nonempty (ℕ × WithTopology Bool ⊤) := inferInstance
  have h132 : (((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → False)) := by
    clear * - h126 h127
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    let : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := h126
    let : Nonempty (ℕ × WithTopology Bool ⊤) := h127
    exact («conditional_rule.sum-not-path-connected» (X := X) (Y := Y) : ((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → False))
  have h125 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic32 (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) h132
  exact h125
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h134 : (TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := (TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)
    intro h1
    let : TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))
  have h133 : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic3 (TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) h134 (fact54 branchAxiom1)
  exact h133
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h137 : (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h136 : ¬(LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic44 (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h137 (fact33 branchAxiom1) (fact51 branchAxiom1)
  exact h136
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h138 : ((LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (LocallyConnectedSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-locally-connected» (X := X) (Y := Y) : (LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (LocallyConnectedSpace (ℕ × WithTopology Bool ⊤)))
  have h135 : ¬(LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic33 (LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (LocallyConnectedSpace (ℕ × WithTopology Bool ⊤)) h138 (fact56 branchAxiom1)
  exact h135
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h141 : (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h140 : ¬(LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic2 (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h141 (fact56 branchAxiom1)
  exact h140
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h142 : ((LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (LocallyPathConnectedSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-locally-path-connected» (X := X) (Y := Y) : (LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (LocallyPathConnectedSpace (ℕ × WithTopology Bool ⊤)))
  have h139 : ¬(LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic33 (LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (LocallyPathConnectedSpace (ℕ × WithTopology Bool ⊤)) h142 (fact58 branchAxiom1)
  exact h139
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h147 : (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.fully-t4-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h146 : ¬(TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic2 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h147 (fact50 branchAxiom1)
  exact h146
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h148 : (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-fully-t4» (X := X) : TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h145 : ¬(DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h148 (fact61 branchAxiom1)
  exact h145
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h149 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h2
    exact («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h144 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic45 (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h149 (fact60 branchAxiom1) (fact62 branchAxiom1)
  exact h144
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h150 : ((TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-locally-arc-connected» (X := X) (Y := Y) : (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤)))
  have h143 : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic33 (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤)) h150 (fact63 branchAxiom1)
  exact h143
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h152 : (TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → (PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := (TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)
    intro h1
    let : TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := h1
    exact («conditional_rule.biconnected-implies-connected» (X := X) : PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))
  have h151 : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic3 (TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) h152 (fact53 branchAxiom1)
  exact h151
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h154 : (TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → (TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := (TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)
    intro h1
    let : TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))
  have h153 : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic2 (TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) h154 (fact65 branchAxiom1)
  exact h153
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h156 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  have h159 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h159
  have h158 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h159
    exact (inferInstance))
  let : Nonempty ℕ := h158
  have h161 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h161
  have h160 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h161
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h160
  have h157 : Nonempty (ℕ × WithTopology Bool ⊤) := inferInstance
  have h162 : (((TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → False)) := by
    clear * - h156 h157
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    let : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := h156
    let : Nonempty (ℕ × WithTopology Bool ⊤) := h157
    exact («conditional_rule.sum-not-strongly-connected» (X := X) (Y := Y) : ((TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → False))
  have h155 : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic32 (TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) h162
  exact h155
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (WithTopology Bool ⊤) := by
  have h167 : (IndiscreteTopology (WithTopology Bool ⊤)) → (LocallyPathConnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (WithTopology Bool ⊤))
  have h166 : LocallyPathConnectedSpace (WithTopology Bool ⊤) := propLogic5 (IndiscreteTopology (WithTopology Bool ⊤)) (LocallyPathConnectedSpace (WithTopology Bool ⊤)) h167 (fact0 branchAxiom1)
  exact h166
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (WithTopology Bool ⊤)) := by
  have h169 : (DiscreteTopology (WithTopology Bool ⊤)) → (IndiscreteTopology (WithTopology Bool ⊤)) → (Subsingleton (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : DiscreteTopology (WithTopology Bool ⊤) := h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h2
    exact («conditional_rule.discrete-indiscrete-implies-subsingleton» (X := X) : Subsingleton (WithTopology Bool ⊤))
  have h168 : ¬(DiscreteTopology (WithTopology Bool ⊤)) := propLogic21 (DiscreteTopology (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) h169 (fact0 branchAxiom1) (fact1 branchAxiom1)
  exact h168
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) := by
  have h170 : (TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) → (LocallyPathConnectedSpace (WithTopology Bool ⊤)) → (DiscreteTopology (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤) := h1
    let : LocallyPathConnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology (WithTopology Bool ⊤))
  have h165 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) := propLogic28 (DiscreteTopology (WithTopology Bool ⊤)) (LocallyPathConnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) h170 (fact68 branchAxiom1) (fact69 branchAxiom1)
  exact h165
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) := by
  have h172 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h172
  have h171 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h172
    exact (inferInstance))
  have h174 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h174
  have h173 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h174
    exact (inferInstance))
  have h175 : ((TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace ℕ) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤))) := by
    clear * - h171 h173
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℕ := h171
    let : Nonempty (WithTopology Bool ⊤) := h173
    exact («conditional_rule.product-totally-path-disconnected» (X := X) (Y := Y) : (TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace ℕ) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)))
  have h164 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) := propLogic77 (TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.TotallyPathDisconnectedSpace ℕ) (TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) h175 (fact70 branchAxiom1)
  exact h164
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h176 : ((TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-totally-path-disconnected» (X := X) (Y := Y) : (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)))
  have h163 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic25 (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) h176 (fact71 branchAxiom1)
  exact h163
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (WithTopology Bool ⊤) := by
  have h181 : (IndiscreteTopology (WithTopology Bool ⊤)) → (PreconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-connected» (X := X) : PreconnectedSpace (WithTopology Bool ⊤))
  have h180 : PreconnectedSpace (WithTopology Bool ⊤) := propLogic4 (PreconnectedSpace (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) h181 (fact0 branchAxiom1)
  exact h180
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) := by
  have h182 : (PreconnectedSpace (WithTopology Bool ⊤)) → (TotallyDisconnectedSpace (WithTopology Bool ⊤)) → (DiscreteTopology (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : PreconnectedSpace (WithTopology Bool ⊤) := h1
    let : TotallyDisconnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (WithTopology Bool ⊤))
  have h179 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) := propLogic24 (PreconnectedSpace (WithTopology Bool ⊤)) (DiscreteTopology (WithTopology Bool ⊤)) (TotallyDisconnectedSpace (WithTopology Bool ⊤)) h182 (fact73 branchAxiom1) (fact69 branchAxiom1)
  exact h179
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤)) := by
  have h184 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h184
  have h183 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h184
    exact (inferInstance))
  have h186 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h186
  have h185 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h186
    exact (inferInstance))
  have h187 : ((TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤)) ↔ (TotallyDisconnectedSpace ℕ) ∧ (TotallyDisconnectedSpace (WithTopology Bool ⊤))) := by
    clear * - h183 h185
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℕ := h183
    let : Nonempty (WithTopology Bool ⊤) := h185
    exact («conditional_rule.product-totally-disconnected» (X := X) (Y := Y) : (TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤)) ↔ (TotallyDisconnectedSpace ℕ) ∧ (TotallyDisconnectedSpace (WithTopology Bool ⊤)))
  have h178 : ¬(TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤)) := propLogic77 (TotallyDisconnectedSpace (WithTopology Bool ⊤)) (TotallyDisconnectedSpace ℕ) (TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤)) h187 (fact74 branchAxiom1)
  exact h178
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h188 : ((TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-totally-disconnected» (X := X) (Y := Y) : (TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤)))
  have h177 : ¬(TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic25 (TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤)) h188 (fact75 branchAxiom1)
  exact h177
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) := by
  have h192 : (TotallySeparatedSpace (WithTopology Bool ⊤)) → (T2Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TotallySeparatedSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space (WithTopology Bool ⊤))
  have h191 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) := propLogic2 (T2Space (WithTopology Bool ⊤)) (TotallySeparatedSpace (WithTopology Bool ⊤)) h192 (fact11 branchAxiom1)
  exact h191
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (ℕ × WithTopology Bool ⊤)) := by
  have h194 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h194
  have h193 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h194
    exact (inferInstance))
  have h196 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h196
  have h195 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h196
    exact (inferInstance))
  have h197 : ((TotallySeparatedSpace (ℕ × WithTopology Bool ⊤)) ↔ (TotallySeparatedSpace ℕ) ∧ (TotallySeparatedSpace (WithTopology Bool ⊤))) := by
    clear * - h193 h195
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℕ := h193
    let : Nonempty (WithTopology Bool ⊤) := h195
    exact («conditional_rule.product-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (ℕ × WithTopology Bool ⊤)) ↔ (TotallySeparatedSpace ℕ) ∧ (TotallySeparatedSpace (WithTopology Bool ⊤)))
  have h190 : ¬(TotallySeparatedSpace (ℕ × WithTopology Bool ⊤)) := propLogic77 (TotallySeparatedSpace (WithTopology Bool ⊤)) (TotallySeparatedSpace ℕ) (TotallySeparatedSpace (ℕ × WithTopology Bool ⊤)) h197 (fact77 branchAxiom1)
  exact h190
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h198 : ((TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TotallySeparatedSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TotallySeparatedSpace (ℕ × WithTopology Bool ⊤)))
  have h189 : ¬(TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic25 (TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallySeparatedSpace (ℕ × WithTopology Bool ⊤)) h198 (fact78 branchAxiom1)
  exact h189
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤) := by
  have h201 : (ZeroDimensionalSpace ℕ) → (ZeroDimensionalSpace (WithTopology Bool ⊤)) → (ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : ZeroDimensionalSpace ℕ := h1
    let : ZeroDimensionalSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.product-zero-dimensional.forward» (X := X) (Y := Y) : ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤))
  have h200 : ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤) := propLogic19 (ZeroDimensionalSpace (WithTopology Bool ⊤)) (ZeroDimensionalSpace ℕ) (ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤)) h201 (fact35 branchAxiom1) (fact28 branchAxiom1)
  exact h200
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := by
  have h202 : ((ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-zero-dimensional» (X := X) (Y := Y) : (ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤)))
  have h199 : ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := propLogic29 (ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤)) h202 (fact33 branchAxiom1) (fact80 branchAxiom1)
  exact h199
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) := by
  have h206 : (TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.ScatteredSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space (WithTopology Bool ⊤))
  have h205 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) := propLogic3 (TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) h206 (fact2 branchAxiom1)
  exact h205
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤)) := by
  have h208 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h208
  have h207 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h208
    exact (inferInstance))
  have h210 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h210
  have h209 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h210
    exact (inferInstance))
  have h211 : ((TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤)) ↔ (TopologyByExample.ScatteredSpace ℕ) ∧ (TopologyByExample.ScatteredSpace (WithTopology Bool ⊤))) := by
    clear * - h207 h209
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℕ := h207
    let : Nonempty (WithTopology Bool ⊤) := h209
    exact («conditional_rule.product-scattered» (X := X) (Y := Y) : (TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤)) ↔ (TopologyByExample.ScatteredSpace ℕ) ∧ (TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)))
  have h204 : ¬(TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤)) := propLogic77 (TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) (TopologyByExample.ScatteredSpace ℕ) (TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤)) h211 (fact82 branchAxiom1)
  exact h204
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h212 : ((TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-scattered» (X := X) (Y := Y) : (TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤)))
  have h203 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic25 (TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤)) h212 (fact83 branchAxiom1)
  exact h203
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h214 : ((DiscreteTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (DiscreteTopology (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (DiscreteTopology (ℕ × WithTopology Bool ⊤)))
  have h213 : ¬(DiscreteTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic33 (DiscreteTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (DiscreteTopology (ℕ × WithTopology Bool ⊤)) h214 (fact62 branchAxiom1)
  exact h213
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h217 : (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h216 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h217 (fact51 branchAxiom1)
  exact h216
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h218 : ((TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace (ℕ × WithTopology Bool ⊤)))
  have h215 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic33 (TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (ℕ × WithTopology Bool ⊤)) h218 (fact86 branchAxiom1)
  exact h215
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h221 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h220 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h221 (fact86 branchAxiom1)
  exact h220
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h222 : ((TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-completely-metrizable» (X := X) (Y := Y) : (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × WithTopology Bool ⊤)))
  have h219 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic33 (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × WithTopology Bool ⊤)) h222 (fact88 branchAxiom1)
  exact h219
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h224 : ((TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.CountablyMetacompactSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-countably-metacompact» (X := X) (Y := Y) : (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.CountablyMetacompactSpace (ℕ × WithTopology Bool ⊤)))
  have h223 : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic33 (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.CountablyMetacompactSpace (ℕ × WithTopology Bool ⊤)) h224 (fact49 branchAxiom1)
  exact h223
end conditionalProof17
open conditionalProof17 in
theorem conditionalWitness17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (¬(T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ∧ (CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ∧ (NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ∧ (CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(DiscreteTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) :=
  ⟨(fact4 branchAxiom1), (fact7 branchAxiom1), (fact13 branchAxiom1), (fact16 branchAxiom1), (fact21 branchAxiom1), (fact32 branchAxiom1), (fact38 branchAxiom1), (fact44 branchAxiom1), (fact48 branchAxiom1), (fact52 branchAxiom1), (fact53 branchAxiom1), (fact54 branchAxiom1), (fact55 branchAxiom1), (fact57 branchAxiom1), (fact59 branchAxiom1), (fact64 branchAxiom1), (fact65 branchAxiom1), (fact66 branchAxiom1), (fact67 branchAxiom1), (fact72 branchAxiom1), (fact76 branchAxiom1), (fact79 branchAxiom1), (fact81 branchAxiom1), (fact84 branchAxiom1), (fact85 branchAxiom1), (fact87 branchAxiom1), (fact89 branchAxiom1), (fact90 branchAxiom1)⟩

namespace conditionalProof28
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h4 : (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : T2Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h3 : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic4 (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h4 (fact0 branchAxiom1)
  exact h3
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h5 : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  have h6 : (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * - h5
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := h5
    intro h1
    let : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.t1-nonempty-implies-has-closed-point» (X := X) : TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h2 : TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic4 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h6 (fact1 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := by
  have h8 : (((TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))
    exact («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h7 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := propLogic0 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) h8
  exact h7
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) := by
  have h11 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
    clear * -
    let X : Type _ := (OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)
    exact («conditional_rule.open-extension-has-closed-point» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))
  have h10 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) := propLogic0 (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h11
  exact h10
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h12 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))
    exact («conditional_rule.indiscrete-tail-blowup-not-t0» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → False))
  have h9 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic1 (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) h12 (fact4 branchAxiom1)
  exact h9
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h13 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-t0» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h1 : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic64 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h13 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact5 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h16 : (T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    intro h1
    let : T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))
  have h15 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic2 (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) h16 (fact5 branchAxiom1)
  exact h15
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h17 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-t1» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h14 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic64 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h17 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact7 branchAxiom1)
  exact h14
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) := by
  have h22 : (((TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
    clear * -
    let X : Type _ := (OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)
    exact («conditional_rule.open-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))
  have h21 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) := propLogic0 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h22
  exact h21
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := by
  have h23 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))
    exact («conditional_rule.indiscrete-tail-blowup-path-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))
  have h20 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := propLogic74 (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h23 (fact4 branchAxiom1) (fact9 branchAxiom1)
  exact h20
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h25 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))
    exact («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → False))
  have h24 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic18 (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h25 (fact4 branchAxiom1)
  exact h24
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h26 : (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    intro h1 h2
    let : T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))
  have h19 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic28 (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) h26 (fact10 branchAxiom1) (fact11 branchAxiom1)
  exact h19
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h27 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-t2» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h18 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic64 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h27 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact12 branchAxiom1)
  exact h18
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h30 : (T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    intro h1
    let : T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))
  have h29 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic2 (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) h30 (fact12 branchAxiom1)
  exact h29
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h31 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-urysohn» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h28 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic64 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h31 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact14 branchAxiom1)
  exact h28
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h34 : (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))
  have h33 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic3 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) h34 (fact14 branchAxiom1)
  exact h33
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h35 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-functionally-hausdorff» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h32 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic65 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h35 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact16 branchAxiom1)
  exact h32
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(RegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := by
  have h40 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  let : Nonempty (OnePoint TopologyByExample.OpenLongRay) := h40
  have h42 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h42
  have h41 : Nonempty (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h42
    exact (inferInstance))
  let : Nonempty (WithTopology (ℕ) ⊤) := h41
  have h39 : Nonempty ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)) := inferInstance
  have h43 : (((RegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → False)) := by
    clear * - h39
    let X : Type _ := (OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)
    let : Nonempty ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)) := h39
    exact («conditional_rule.open-extension-not-regular» (X := X) : ((RegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → False))
  have h38 : ¬(RegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := propLogic32 (RegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h43
  exact h38
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h44 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (RegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (RegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))
    exact («conditional_rule.indiscrete-tail-blowup-regular» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (RegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (RegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))
  have h37 : ¬(RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic78 (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (RegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h44 (fact4 branchAxiom1) (fact18 branchAxiom1)
  exact h37
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h45 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h36 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic64 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h45 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact19 branchAxiom1)
  exact h36
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := by
  have h50 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  let : Nonempty (OnePoint TopologyByExample.OpenLongRay) := h50
  have h52 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h52
  have h51 : Nonempty (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h52
    exact (inferInstance))
  let : Nonempty (WithTopology (ℕ) ⊤) := h51
  have h49 : Nonempty ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)) := inferInstance
  have h53 : (((CompletelyRegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → False)) := by
    clear * - h49
    let X : Type _ := (OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)
    let : Nonempty ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)) := h49
    exact («conditional_rule.open-extension-not-completely-regular» (X := X) : ((CompletelyRegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → False))
  have h48 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := propLogic32 (CompletelyRegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h53
  exact h48
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h54 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (CompletelyRegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyRegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))
    exact («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (CompletelyRegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyRegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))
  have h47 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic79 (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (CompletelyRegularSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h54 (fact4 branchAxiom1) (fact21 branchAxiom1)
  exact h47
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h55 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-completely-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h46 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic65 (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h55 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact22 branchAxiom1)
  exact h46
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h58 : (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h57 : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic5 (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h58 (fact24 branchAxiom1)
  exact h57
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) := by
  have h61 : (((NormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
    clear * -
    let X : Type _ := (OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)
    exact («conditional_rule.open-extension-normal» (X := X) : ((NormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))
  have h60 : NormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) := propLogic0 (NormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h61
  exact h60
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := by
  have h62 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (NormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (NormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))
    exact («conditional_rule.indiscrete-tail-blowup-normal» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (NormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (NormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))
  have h59 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := propLogic74 (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (NormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h62 (fact4 branchAxiom1) (fact26 branchAxiom1)
  exact h59
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h63 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h56 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic63 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h63 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact25 branchAxiom1) (fact27 branchAxiom1)
  exact h56
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : IndiscreteTopology (WithTopology (ℕ) ⊤) := by
  have h68 : IndiscreteTopology (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
  exact h68
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder TopologyByExample.OpenLongRay, letI := o; OrderTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h71 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, letI := o; OrderTopology TopologyByExample.OpenLongRay) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h70 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic4 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, letI := o; OrderTopology TopologyByExample.OpenLongRay) h71 (fact30 branchAxiom1)
    exact h70
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h73 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, letI := o; OrderTopology TopologyByExample.OpenLongRay) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
    have h72 : T2Space TopologyByExample.OpenLongRay := propLogic5 (∃ o : LinearOrder TopologyByExample.OpenLongRay, letI := o; OrderTopology TopologyByExample.OpenLongRay) (T2Space TopologyByExample.OpenLongRay) h73 (fact30 branchAxiom1)
    exact h72
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) := by
  have h74 : (((CompletelyNormalSpace TopologyByExample.OpenLongRay) → (T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenLongRay
    exact («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := X) : ((CompletelyNormalSpace TopologyByExample.OpenLongRay) → (T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay))))
  have h69 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) := propLogic13 (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) (CompletelyNormalSpace TopologyByExample.OpenLongRay) (T2Space TopologyByExample.OpenLongRay) (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) h74 (fact31 branchAxiom1) (fact32 branchAxiom1) (fact33 branchAxiom1)
  exact h69
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)) := by
  have h76 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h76
  have h75 : Nonempty (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h76
    exact (inferInstance))
  have h77 : (((IndiscreteTopology (WithTopology (ℕ) ⊤)) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) → (CompletelyNormalSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) ∧ ((IndiscreteTopology (WithTopology (ℕ) ⊤)) → (CompletelyNormalSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) := by
    clear * - h75
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    let Y : Type _ := WithTopology (ℕ) ⊤
    let : Nonempty (WithTopology (ℕ) ⊤) := h75
    exact («conditional_rule.product-indiscrete-completely-normal» (X := X) (Y := Y) : ((IndiscreteTopology (WithTopology (ℕ) ⊤)) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) → (CompletelyNormalSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) ∧ ((IndiscreteTopology (WithTopology (ℕ) ⊤)) → (CompletelyNormalSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay))))
  have h67 : CompletelyNormalSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)) := propLogic75 (CompletelyNormalSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) (IndiscreteTopology (WithTopology (ℕ) ⊤)) h77 (fact29 branchAxiom1) (fact34 branchAxiom1)
  exact h67
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) := by
  have h78 : ((CompletelyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) ↔ (CompletelyNormalSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := by
    clear * -
    let X : Type _ := (OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)
    exact («conditional_rule.open-extension-completely-normal» (X := X) : (CompletelyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) ↔ (CompletelyNormalSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))
  have h66 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) := propLogic53 (CompletelyNormalSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) (CompletelyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h78 (fact35 branchAxiom1)
  exact h66
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := by
  have h79 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (CompletelyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))
    exact («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (CompletelyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))
  have h65 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := propLogic75 (CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (CompletelyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h79 (fact4 branchAxiom1) (fact36 branchAxiom1)
  exact h65
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h80 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-completely-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h64 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic66 (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h80 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact24 branchAxiom1) (fact37 branchAxiom1)
  exact h64
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := by
  have h85 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  let : Nonempty (OnePoint TopologyByExample.OpenLongRay) := h85
  have h87 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h87
  have h86 : Nonempty (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h87
    exact (inferInstance))
  let : Nonempty (WithTopology (ℕ) ⊤) := h86
  have h84 : Nonempty ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)) := inferInstance
  have h88 : (((PerfectlyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → False)) := by
    clear * - h84
    let X : Type _ := (OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)
    let : Nonempty ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)) := h84
    exact («conditional_rule.open-extension-not-perfectly-normal» (X := X) : ((PerfectlyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → False))
  have h83 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := propLogic32 (PerfectlyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h88
  exact h83
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h89 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (PerfectlyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PerfectlyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))
    exact («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (PerfectlyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PerfectlyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))
  have h82 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic78 (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) (PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (PerfectlyNormalSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h89 (fact4 branchAxiom1) (fact39 branchAxiom1)
  exact h82
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h90 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-perfectly-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h81 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic64 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h90 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact40 branchAxiom1)
  exact h81
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) := by
  have h94 : (((PreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
    clear * -
    let X : Type _ := (OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)
    exact («conditional_rule.open-extension-connected» (X := X) : ((PreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))
  have h93 : PreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) := propLogic0 (PreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h94
  exact h93
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := by
  have h95 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (PreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))
    exact («conditional_rule.indiscrete-tail-blowup-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (PreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))
  have h92 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := propLogic75 (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (PreconnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h95 (fact4 branchAxiom1) (fact43 branchAxiom1)
  exact h92
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h96 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h91 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic66 (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h96 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact42 branchAxiom1) (fact44 branchAxiom1)
  exact h91
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h99 : (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.connected-locally-path-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h98 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic50 (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h99 (fact42 branchAxiom1) (fact46 branchAxiom1)
  exact h98
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h100 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h97 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic63 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h100 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact47 branchAxiom1) (fact10 branchAxiom1)
  exact h97
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h102 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h101 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic65 (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h102 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact11 branchAxiom1)
  exact h101
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h105 : (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h104 : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic4 (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h105 (fact46 branchAxiom1)
  exact h104
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (WithTopology (ℕ) ⊤) := by
  have h111 : (IndiscreteTopology (WithTopology (ℕ) ⊤)) → (LocallyPathConnectedSpace (WithTopology (ℕ) ⊤)) := by
    clear * -
    let X : Type _ := WithTopology (ℕ) ⊤
    intro h1
    let : IndiscreteTopology (WithTopology (ℕ) ⊤) := h1
    exact («conditional_rule.indiscrete-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (WithTopology (ℕ) ⊤))
  have h110 : LocallyPathConnectedSpace (WithTopology (ℕ) ⊤) := propLogic5 (IndiscreteTopology (WithTopology (ℕ) ⊤)) (LocallyPathConnectedSpace (WithTopology (ℕ) ⊤)) h111 (fact29 branchAxiom1)
  exact h110
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (WithTopology (ℕ) ⊤) := by
  have h112 : (LocallyPathConnectedSpace (WithTopology (ℕ) ⊤)) → (LocallyConnectedSpace (WithTopology (ℕ) ⊤)) := by
    clear * -
    let X : Type _ := WithTopology (ℕ) ⊤
    intro h1
    let : LocallyPathConnectedSpace (WithTopology (ℕ) ⊤) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (WithTopology (ℕ) ⊤))
  have h109 : LocallyConnectedSpace (WithTopology (ℕ) ⊤) := propLogic4 (LocallyConnectedSpace (WithTopology (ℕ) ⊤)) (LocallyPathConnectedSpace (WithTopology (ℕ) ⊤)) h112 (fact52 branchAxiom1)
  exact h109
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)) := by
  have h113 : (LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) → (LocallyConnectedSpace (WithTopology (ℕ) ⊤)) → (LocallyConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    let Y : Type _ := WithTopology (ℕ) ⊤
    intro h1 h2
    let : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := h1
    let : LocallyConnectedSpace (WithTopology (ℕ) ⊤) := h2
    exact («conditional_rule.product-locally-connected.forward» (X := X) (Y := Y) : LocallyConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
  have h108 : LocallyConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)) := propLogic7 (LocallyConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) (LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (LocallyConnectedSpace (WithTopology (ℕ) ⊤)) h113 (fact51 branchAxiom1) (fact53 branchAxiom1)
  exact h108
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) := by
  have h114 : ((LocallyConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) ↔ (LocallyConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := by
    clear * -
    let X : Type _ := (OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)
    exact («conditional_rule.open-extension-locally-connected» (X := X) : (LocallyConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) ↔ (LocallyConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))
  have h107 : LocallyConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) := propLogic53 (LocallyConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) (LocallyConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h114 (fact54 branchAxiom1)
  exact h107
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := by
  have h115 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (LocallyConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))
    exact («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (LocallyConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))
  have h106 : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := propLogic74 (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (LocallyConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h115 (fact4 branchAxiom1) (fact55 branchAxiom1)
  exact h106
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h116 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-locally-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h103 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic63 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h116 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact50 branchAxiom1) (fact56 branchAxiom1)
  exact h103
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) := by
  have h121 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  have h123 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h123
  have h122 : Nonempty (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h123
    exact (inferInstance))
  have h124 : ((LocallyPathConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) ↔ (LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyPathConnectedSpace (WithTopology (ℕ) ⊤))) := by
    clear * - h121 h122
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    let Y : Type _ := WithTopology (ℕ) ⊤
    let : Nonempty (OnePoint TopologyByExample.OpenLongRay) := h121
    let : Nonempty (WithTopology (ℕ) ⊤) := h122
    exact («conditional_rule.product-locally-path-connected» (X := X) (Y := Y) : (LocallyPathConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) ↔ (LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyPathConnectedSpace (WithTopology (ℕ) ⊤)))
  have h120 : ¬(LocallyPathConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) := propLogic33 (LocallyPathConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) (LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (LocallyPathConnectedSpace (WithTopology (ℕ) ⊤)) h124 (fact58 branchAxiom1)
  exact h120
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := by
  have h125 : ((LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) ↔ (LocallyPathConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := by
    clear * -
    let X : Type _ := (OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)
    exact («conditional_rule.open-extension-locally-path-connected» (X := X) : (LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) ↔ (LocallyPathConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))
  have h119 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := propLogic69 (LocallyPathConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))) (LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h125 (fact59 branchAxiom1)
  exact h119
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h126 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))
    exact («conditional_rule.indiscrete-tail-blowup-locally-path-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))
  have h118 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic78 (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h126 (fact4 branchAxiom1) (fact60 branchAxiom1)
  exact h118
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h127 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-locally-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h117 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic64 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h127 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact61 branchAxiom1)
  exact h117
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h130 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))
    exact («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → False))
  have h129 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic1 (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) h130 (fact4 branchAxiom1)
  exact h129
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h131 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-locally-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h128 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic64 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h131 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact63 branchAxiom1)
  exact h128
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h135 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))
    exact («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → False))
  have h134 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic18 (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) h135 (fact4 branchAxiom1)
  exact h134
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h136 : (TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))
  have h133 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic2 (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) h136 (fact65 branchAxiom1)
  exact h133
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h137 : Nontrivial (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  have h138 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * - h137
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    let : Nontrivial (TopologyByExample.NyikosArcSpace branchAxiom1) := h137
    exact («conditional_rule.wedge-not-biconnected-right» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h132 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic62 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) h138 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact42 branchAxiom1) (fact44 branchAxiom1) (fact66 branchAxiom1)
  exact h132
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h140 : (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))
  have h139 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic2 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) h140 (fact67 branchAxiom1)
  exact h139
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h143 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))
    exact («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → False))
  have h142 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic1 (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) h143 (fact4 branchAxiom1)
  exact h142
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h144 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-strongly-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h141 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic64 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h144 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact69 branchAxiom1)
  exact h141
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h147 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))
    exact («conditional_rule.indiscrete-tail-blowup-not-totally-path-disconnected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → False))
  have h146 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic1 (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) h147 (fact4 branchAxiom1)
  exact h146
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h148 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-totally-path-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h145 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic64 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h148 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact71 branchAxiom1)
  exact h145
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h151 : (TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    intro h1
    let : TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := h1
    exact («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))
  have h150 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic3 (TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) h151 (fact71 branchAxiom1)
  exact h150
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h152 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-totally-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h149 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic64 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h152 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact73 branchAxiom1)
  exact h149
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h155 : (TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))
  have h154 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic2 (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) h155 (fact12 branchAxiom1)
  exact h154
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h156 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-totally-separated» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h153 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic64 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h156 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact75 branchAxiom1)
  exact h153
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h159 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))
    exact («conditional_rule.indiscrete-tail-blowup-not-zero-dimensional» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → False))
  have h158 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic1 (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) (ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) h159 (fact4 branchAxiom1)
  exact h158
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h160 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-zero-dimensional» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h157 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic64 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h160 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact77 branchAxiom1)
  exact h157
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h163 : (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    intro h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))
  have h162 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic3 (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) h163 (fact5 branchAxiom1)
  exact h162
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h164 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-scattered» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h161 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic64 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h164 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact79 branchAxiom1)
  exact h161
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h167 : (DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    intro h1
    let : DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := h1
    exact («conditional_rule.discrete-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))
  have h166 : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic3 (DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) h167 (fact77 branchAxiom1)
  exact h166
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h168 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) → (DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-discrete» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) → (DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h165 : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic65 (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h168 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact81 branchAxiom1)
  exact h165
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h171 : (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))
  have h170 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic3 (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) h171 (fact19 branchAxiom1)
  exact h170
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h172 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h169 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic64 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h172 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact83 branchAxiom1)
  exact h169
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
  have h175 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    intro h1 h2
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := h1
    let : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))) := h2
    exact («conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))
  have h174 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) := propLogic21 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) h175 (fact56 branchAxiom1) (fact61 branchAxiom1)
  exact h174
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h176 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-completely-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h173 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic65 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h176 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact85 branchAxiom1)
  exact h173
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by exact TopologyByExample.NyikosArcSpace.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := by
  have h178 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))
    exact («conditional_rule.wedge-countably-metacompact» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))))
  have h177 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) := propLogic70 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h178 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact87 branchAxiom1)
  exact h177
end conditionalProof28
open conditionalProof28 in
theorem conditionalWitness28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.OpenExtension ((OnePoint TopologyByExample.OpenLongRay) × (WithTopology (ℕ) ⊤))))))) :=
  ⟨(fact6 branchAxiom1), (fact8 branchAxiom1), (fact13 branchAxiom1), (fact15 branchAxiom1), (fact17 branchAxiom1), (fact20 branchAxiom1), (fact23 branchAxiom1), (fact28 branchAxiom1), (fact38 branchAxiom1), (fact41 branchAxiom1), (fact45 branchAxiom1), (fact48 branchAxiom1), (fact49 branchAxiom1), (fact57 branchAxiom1), (fact62 branchAxiom1), (fact64 branchAxiom1), (fact67 branchAxiom1), (fact68 branchAxiom1), (fact70 branchAxiom1), (fact72 branchAxiom1), (fact74 branchAxiom1), (fact76 branchAxiom1), (fact78 branchAxiom1), (fact80 branchAxiom1), (fact82 branchAxiom1), (fact84 branchAxiom1), (fact86 branchAxiom1), (fact88 branchAxiom1)⟩

namespace conditionalProof41
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h4 : (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : T2Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h3 : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic4 (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h4 (fact0 branchAxiom1)
  exact h3
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h5 : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  have h6 : (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * - h5
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := h5
    intro h1
    let : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.t1-nonempty-implies-has-closed-point» (X := X) : TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h2 : TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic4 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h6 (fact1 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := by
  have h8 : (((TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    let Y : Type _ := TopologyByExample.LongLine
    exact («conditional_rule.wedge-has-closed-point» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h7 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := propLogic0 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) h8
  exact h7
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h10 : (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h9 : T0Space (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic4 (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h10 (fact1 branchAxiom1)
  exact h9
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := by
  have h13 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-has-closed-point» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h12 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := propLogic0 (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h13
  exact h12
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder TopologyByExample.LongLine, letI := o; OrderTopology TopologyByExample.LongLine := TopologyByExample.LongLine.exists_linearOrder_orderTopology
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h17 : (∃ o : LinearOrder TopologyByExample.LongLine, letI := o; OrderTopology TopologyByExample.LongLine) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
    have h16 : T2Space TopologyByExample.LongLine := propLogic5 (∃ o : LinearOrder TopologyByExample.LongLine, letI := o; OrderTopology TopologyByExample.LongLine) (T2Space TopologyByExample.LongLine) h17 (fact6 branchAxiom1)
    exact h16
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.LongLine := by
  have h18 : (T2Space TopologyByExample.LongLine) → (T1Space TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    let : T2Space TopologyByExample.LongLine := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.LongLine)
  have h15 : T1Space TopologyByExample.LongLine := propLogic4 (T1Space TopologyByExample.LongLine) (T2Space TopologyByExample.LongLine) h18 (fact7 branchAxiom1)
  exact h15
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint TopologyByExample.LongLine := by
  have h19 : Nonempty TopologyByExample.LongLine := inferInstance
  have h20 : (T1Space TopologyByExample.LongLine) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) := by
    clear * - h19
    let X : Type _ := TopologyByExample.LongLine
    let : Nonempty TopologyByExample.LongLine := h19
    intro h1
    let : T1Space TopologyByExample.LongLine := h1
    exact («conditional_rule.t1-nonempty-implies-has-closed-point» (X := X) : TopologyByExample.HasClosedPoint TopologyByExample.LongLine)
  have h14 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine := propLogic4 (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) (T1Space TopologyByExample.LongLine) h20 (fact8 branchAxiom1)
  exact h14
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly := by
  have h27 : (TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1
    let : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := h1
    exact («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly)
  have h26 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly := propLogic4 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly) (TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly) h27 (fact10 branchAxiom1)
  exact h26
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space TopologyByExample.Butterfly := by
  have h28 : (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly) → (T25Space TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space TopologyByExample.Butterfly)
  have h25 : T25Space TopologyByExample.Butterfly := propLogic5 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly) (T25Space TopologyByExample.Butterfly) h28 (fact11 branchAxiom1)
  exact h25
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.Butterfly := by
  have h29 : (T25Space TopologyByExample.Butterfly) → (T2Space TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1
    let : T25Space TopologyByExample.Butterfly := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space TopologyByExample.Butterfly)
  have h24 : T2Space TopologyByExample.Butterfly := propLogic4 (T2Space TopologyByExample.Butterfly) (T25Space TopologyByExample.Butterfly) h29 (fact12 branchAxiom1)
  exact h24
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.Butterfly := by
  have h30 : (T2Space TopologyByExample.Butterfly) → (T1Space TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1
    let : T2Space TopologyByExample.Butterfly := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.Butterfly)
  have h23 : T1Space TopologyByExample.Butterfly := propLogic4 (T1Space TopologyByExample.Butterfly) (T2Space TopologyByExample.Butterfly) h30 (fact13 branchAxiom1)
  exact h23
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space TopologyByExample.Butterfly := by
  have h31 : (T1Space TopologyByExample.Butterfly) → (T0Space TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1
    let : T1Space TopologyByExample.Butterfly := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.Butterfly)
  have h22 : T0Space TopologyByExample.Butterfly := propLogic4 (T0Space TopologyByExample.Butterfly) (T1Space TopologyByExample.Butterfly) h31 (fact14 branchAxiom1)
  exact h22
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := by
  have h32 : ((T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) ↔ (T0Space TopologyByExample.Butterfly)) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-t0» (X := X) : (T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) ↔ (T0Space TopologyByExample.Butterfly))
  have h21 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := propLogic53 (T0Space TopologyByExample.Butterfly) (T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h32 (fact15 branchAxiom1)
  exact h21
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space TopologyByExample.LongLine := by
  have h34 : (T1Space TopologyByExample.LongLine) → (T0Space TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    let : T1Space TopologyByExample.LongLine := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.LongLine)
  have h33 : T0Space TopologyByExample.LongLine := propLogic4 (T0Space TopologyByExample.LongLine) (T1Space TopologyByExample.LongLine) h34 (fact8 branchAxiom1)
  exact h33
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := by
  have h35 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T0Space TopologyByExample.LongLine) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T0Space TopologyByExample.LongLine))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    let Y : Type _ := TopologyByExample.LongLine
    exact («conditional_rule.wedge-t0» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T0Space TopologyByExample.LongLine) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T0Space TopologyByExample.LongLine)))
  have h11 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := propLogic63 (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (T0Space TopologyByExample.LongLine) (T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h35 (fact5 branchAxiom1) (fact9 branchAxiom1) (fact16 branchAxiom1) (fact17 branchAxiom1)
  exact h11
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := by
  have h36 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-t0» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h1 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := propLogic63 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h36 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact4 branchAxiom1) (fact18 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h40 : Nonempty TopologyByExample.Butterfly := inferInstance
  have h41 : (((T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False)) := by
    clear * - h40
    let X : Type _ := TopologyByExample.Butterfly
    let : Nonempty TopologyByExample.Butterfly := h40
    exact («conditional_rule.open-extension-not-t1» (X := X) : ((T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False))
  have h39 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic32 (T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h41
  exact h39
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := by
  have h42 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T1Space TopologyByExample.LongLine) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T1Space TopologyByExample.LongLine))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    let Y : Type _ := TopologyByExample.LongLine
    exact («conditional_rule.wedge-t1» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T1Space TopologyByExample.LongLine) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T1Space TopologyByExample.LongLine)))
  have h38 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := propLogic67 (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (T1Space TopologyByExample.LongLine) (T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h42 (fact5 branchAxiom1) (fact9 branchAxiom1) (fact20 branchAxiom1)
  exact h38
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
  have h43 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-t1» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h37 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := propLogic64 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h43 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact21 branchAxiom1)
  exact h37
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h47 : Nonempty TopologyByExample.Butterfly := inferInstance
  have h48 : (((T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False)) := by
    clear * - h47
    let X : Type _ := TopologyByExample.Butterfly
    let : Nonempty TopologyByExample.Butterfly := h47
    exact («conditional_rule.open-extension-not-t2» (X := X) : ((T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False))
  have h46 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic32 (T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h48
  exact h46
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := by
  have h49 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T2Space TopologyByExample.LongLine) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T2Space TopologyByExample.LongLine))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    let Y : Type _ := TopologyByExample.LongLine
    exact («conditional_rule.wedge-t2» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T2Space TopologyByExample.LongLine) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T2Space TopologyByExample.LongLine)))
  have h45 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := propLogic67 (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (T2Space TopologyByExample.LongLine) (T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h49 (fact5 branchAxiom1) (fact9 branchAxiom1) (fact23 branchAxiom1)
  exact h45
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
  have h50 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-t2» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h44 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := propLogic64 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h50 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact24 branchAxiom1)
  exact h44
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h54 : Nonempty TopologyByExample.Butterfly := inferInstance
  have h55 : (((T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False)) := by
    clear * - h54
    let X : Type _ := TopologyByExample.Butterfly
    let : Nonempty TopologyByExample.Butterfly := h54
    exact («conditional_rule.open-extension-not-urysohn» (X := X) : ((T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False))
  have h53 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic32 (T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h55
  exact h53
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := by
  have h56 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T25Space TopologyByExample.LongLine) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T25Space TopologyByExample.LongLine))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    let Y : Type _ := TopologyByExample.LongLine
    exact («conditional_rule.wedge-urysohn» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (T25Space TopologyByExample.LongLine) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T25Space TopologyByExample.LongLine)))
  have h52 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := propLogic67 (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (T25Space TopologyByExample.LongLine) (T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h56 (fact5 branchAxiom1) (fact9 branchAxiom1) (fact26 branchAxiom1)
  exact h52
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
  have h57 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-urysohn» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h51 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := propLogic64 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h57 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact27 branchAxiom1)
  exact h51
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h61 : Nonempty TopologyByExample.Butterfly := inferInstance
  have h62 : (((TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False)) := by
    clear * - h61
    let X : Type _ := TopologyByExample.Butterfly
    let : Nonempty TopologyByExample.Butterfly := h61
    exact («conditional_rule.open-extension-not-functionally-hausdorff» (X := X) : ((TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False))
  have h60 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic32 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h62
  exact h60
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := by
  have h63 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LongLine) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LongLine))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    let Y : Type _ := TopologyByExample.LongLine
    exact («conditional_rule.wedge-functionally-hausdorff» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LongLine) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LongLine)))
  have h59 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := propLogic70 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LongLine) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h63 (fact5 branchAxiom1) (fact9 branchAxiom1) (fact29 branchAxiom1)
  exact h59
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
  have h64 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-functionally-hausdorff» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h58 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := propLogic65 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h64 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact30 branchAxiom1)
  exact h58
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h68 : Nonempty TopologyByExample.Butterfly := inferInstance
  have h69 : (((RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False)) := by
    clear * - h68
    let X : Type _ := TopologyByExample.Butterfly
    let : Nonempty TopologyByExample.Butterfly := h68
    exact («conditional_rule.open-extension-not-regular» (X := X) : ((RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False))
  have h67 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic32 (RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h69
  exact h67
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := by
  have h70 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (RegularSpace TopologyByExample.LongLine) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (RegularSpace TopologyByExample.LongLine))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    let Y : Type _ := TopologyByExample.LongLine
    exact («conditional_rule.wedge-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (RegularSpace TopologyByExample.LongLine) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (RegularSpace TopologyByExample.LongLine)))
  have h66 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := propLogic67 (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (RegularSpace TopologyByExample.LongLine) (RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h70 (fact5 branchAxiom1) (fact9 branchAxiom1) (fact32 branchAxiom1)
  exact h66
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
  have h71 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h65 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := propLogic64 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h71 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact33 branchAxiom1)
  exact h65
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h75 : Nonempty TopologyByExample.Butterfly := inferInstance
  have h76 : (((CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False)) := by
    clear * - h75
    let X : Type _ := TopologyByExample.Butterfly
    let : Nonempty TopologyByExample.Butterfly := h75
    exact («conditional_rule.open-extension-not-completely-regular» (X := X) : ((CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → False))
  have h74 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic32 (CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h76
  exact h74
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := by
  have h77 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyRegularSpace TopologyByExample.LongLine) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyRegularSpace TopologyByExample.LongLine))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    let Y : Type _ := TopologyByExample.LongLine
    exact («conditional_rule.wedge-completely-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyRegularSpace TopologyByExample.LongLine) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyRegularSpace TopologyByExample.LongLine)))
  have h73 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := propLogic70 (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (CompletelyRegularSpace TopologyByExample.LongLine) (CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h77 (fact5 branchAxiom1) (fact9 branchAxiom1) (fact35 branchAxiom1)
  exact h73
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
  have h78 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-completely-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h72 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := propLogic65 (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h78 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact36 branchAxiom1)
  exact h72
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h81 : (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h80 : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic5 (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h81 (fact38 branchAxiom1)
  exact h80
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := by
  have h84 : (((NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-normal» (X := X) : ((NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h83 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := propLogic0 (NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h84
  exact h83
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h87 : (∃ o : LinearOrder TopologyByExample.LongLine, letI := o; OrderTopology TopologyByExample.LongLine) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h86 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic4 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, letI := o; OrderTopology TopologyByExample.LongLine) h87 (fact6 branchAxiom1)
    exact h86
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace TopologyByExample.LongLine := by
  have h88 : (CompletelyNormalSpace TopologyByExample.LongLine) → (NormalSpace TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    let : CompletelyNormalSpace TopologyByExample.LongLine := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace TopologyByExample.LongLine)
  have h85 : NormalSpace TopologyByExample.LongLine := propLogic5 (CompletelyNormalSpace TopologyByExample.LongLine) (NormalSpace TopologyByExample.LongLine) h88 (fact41 branchAxiom1)
  exact h85
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := by
  have h89 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (NormalSpace TopologyByExample.LongLine) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (NormalSpace TopologyByExample.LongLine))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    let Y : Type _ := TopologyByExample.LongLine
    exact («conditional_rule.wedge-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (NormalSpace TopologyByExample.LongLine) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (NormalSpace TopologyByExample.LongLine)))
  have h82 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := propLogic63 (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (NormalSpace TopologyByExample.LongLine) (NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h89 (fact5 branchAxiom1) (fact9 branchAxiom1) (fact40 branchAxiom1) (fact42 branchAxiom1)
  exact h82
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := by
  have h90 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h79 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := propLogic63 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h90 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact39 branchAxiom1) (fact43 branchAxiom1)
  exact h79
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace TopologyByExample.Butterfly := by
  have h96 : (RegularSpace TopologyByExample.Butterfly) → (HereditarilyLindelofSpace TopologyByExample.Butterfly) → (PerfectlyNormalSpace TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1 h2
    let : RegularSpace TopologyByExample.Butterfly := h1
    let : HereditarilyLindelofSpace TopologyByExample.Butterfly := h2
    exact («conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.Butterfly)
  have h95 : PerfectlyNormalSpace TopologyByExample.Butterfly := propLogic51 (HereditarilyLindelofSpace TopologyByExample.Butterfly) (PerfectlyNormalSpace TopologyByExample.Butterfly) (RegularSpace TopologyByExample.Butterfly) h96 (fact45 branchAxiom1) (fact46 branchAxiom1)
  exact h95
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.Butterfly := by
  have h97 : (PerfectlyNormalSpace TopologyByExample.Butterfly) → (CompletelyNormalSpace TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1
    let : PerfectlyNormalSpace TopologyByExample.Butterfly := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.Butterfly)
  have h94 : CompletelyNormalSpace TopologyByExample.Butterfly := propLogic4 (CompletelyNormalSpace TopologyByExample.Butterfly) (PerfectlyNormalSpace TopologyByExample.Butterfly) h97 (fact47 branchAxiom1)
  exact h94
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := by
  have h98 : ((CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) ↔ (CompletelyNormalSpace TopologyByExample.Butterfly)) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-completely-normal» (X := X) : (CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) ↔ (CompletelyNormalSpace TopologyByExample.Butterfly))
  have h93 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := propLogic53 (CompletelyNormalSpace TopologyByExample.Butterfly) (CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h98 (fact48 branchAxiom1)
  exact h93
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := by
  have h99 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyNormalSpace TopologyByExample.LongLine) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyNormalSpace TopologyByExample.LongLine))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    let Y : Type _ := TopologyByExample.LongLine
    exact («conditional_rule.wedge-completely-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (CompletelyNormalSpace TopologyByExample.LongLine) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyNormalSpace TopologyByExample.LongLine)))
  have h92 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := propLogic66 (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (CompletelyNormalSpace TopologyByExample.LongLine) (CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h99 (fact5 branchAxiom1) (fact9 branchAxiom1) (fact49 branchAxiom1) (fact41 branchAxiom1)
  exact h92
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := by
  have h100 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-completely-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h91 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := propLogic66 (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h100 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact38 branchAxiom1) (fact50 branchAxiom1)
  exact h91
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by exact TopologyByExample.NyikosArcSpace.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h104 : (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h103 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic2 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h104 (fact52 branchAxiom1)
  exact h103
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h105 : (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h102 : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic2 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h105 (fact53 branchAxiom1)
  exact h102
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
  have h106 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-perfectly-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h101 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := propLogic67 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h106 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact54 branchAxiom1)
  exact h101
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := by
  have h110 : (((PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-connected» (X := X) : ((PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h109 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := propLogic0 (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h110
  exact h109
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace TopologyByExample.LongLine := by
  have h112 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine) → (PreconnectedSpace TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.LongLine)
  have h111 : PreconnectedSpace TopologyByExample.LongLine := propLogic4 (PreconnectedSpace TopologyByExample.LongLine) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine) h112 (fact58 branchAxiom1)
  exact h111
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := by
  have h113 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PreconnectedSpace TopologyByExample.LongLine) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PreconnectedSpace TopologyByExample.LongLine))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    let Y : Type _ := TopologyByExample.LongLine
    exact («conditional_rule.wedge-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PreconnectedSpace TopologyByExample.LongLine) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PreconnectedSpace TopologyByExample.LongLine)))
  have h108 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := propLogic66 (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (PreconnectedSpace TopologyByExample.LongLine) (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h113 (fact5 branchAxiom1) (fact9 branchAxiom1) (fact57 branchAxiom1) (fact59 branchAxiom1)
  exact h108
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := by
  have h114 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h107 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := propLogic66 (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h114 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact56 branchAxiom1) (fact60 branchAxiom1)
  exact h107
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h117 : (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.connected-locally-path-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h116 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic50 (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h117 (fact56 branchAxiom1) (fact62 branchAxiom1)
  exact h116
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := by
  have h120 : (((TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h119 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := propLogic0 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h120
  exact h119
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := by
  have h121 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    let Y : Type _ := TopologyByExample.LongLine
    exact («conditional_rule.wedge-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine)))
  have h118 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := propLogic63 (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h121 (fact5 branchAxiom1) (fact9 branchAxiom1) (fact64 branchAxiom1) (fact58 branchAxiom1)
  exact h118
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := by
  have h122 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h115 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := propLogic63 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h122 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact63 branchAxiom1) (fact65 branchAxiom1)
  exact h115
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h125 : (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : T2Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h124 : TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic36 (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h125 (fact0 branchAxiom1) (fact63 branchAxiom1)
  exact h124
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly := by
  have h129 : (RegularSpace TopologyByExample.Butterfly) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly) → (TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1 h2 h3
    let : RegularSpace TopologyByExample.Butterfly := h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := h2
    let : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := h3
    exact («conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly)
  have h128 : TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly := propLogic80 (TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly) (RegularSpace TopologyByExample.Butterfly) h129 (fact45 branchAxiom1) (fact68 branchAxiom1) (fact69 branchAxiom1)
  exact h128
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace TopologyByExample.Butterfly := by
  have h132 : (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly) → (LocallyPathConnectedSpace TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace TopologyByExample.Butterfly)
  have h131 : LocallyPathConnectedSpace TopologyByExample.Butterfly := propLogic5 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly) (LocallyPathConnectedSpace TopologyByExample.Butterfly) h132 (fact69 branchAxiom1)
  exact h131
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.Butterfly) := by
  have h134 : (DiscreteTopology TopologyByExample.Butterfly) → (WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1
    let : DiscreteTopology TopologyByExample.Butterfly := h1
    exact («conditional_rule.discrete-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.Butterfly)
  have h133 : ¬(DiscreteTopology TopologyByExample.Butterfly) := propLogic3 (DiscreteTopology TopologyByExample.Butterfly) (WeaklyLocallyCompactSpace TopologyByExample.Butterfly) h134 (fact72 branchAxiom1)
  exact h133
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) := by
  have h135 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) → (LocallyPathConnectedSpace TopologyByExample.Butterfly) → (DiscreteTopology TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly := h1
    let : LocallyPathConnectedSpace TopologyByExample.Butterfly := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Butterfly)
  have h130 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) := propLogic28 (DiscreteTopology TopologyByExample.Butterfly) (LocallyPathConnectedSpace TopologyByExample.Butterfly) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) h135 (fact71 branchAxiom1) (fact73 branchAxiom1)
  exact h130
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := by
  have h136 : (((TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) ∨ (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := X) : ((TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) ∨ (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h127 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := propLogic68 (TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly) (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) h136 (fact70 branchAxiom1) (fact74 branchAxiom1)
  exact h127
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine := by
  have h138 : (T2Space TopologyByExample.LongLine) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine) → (TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1 h2
    let : T2Space TopologyByExample.LongLine := h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine)
  have h137 : TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine := propLogic36 (TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine) (T2Space TopologyByExample.LongLine) h138 (fact7 branchAxiom1) (fact58 branchAxiom1)
  exact h137
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := by
  have h139 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    let Y : Type _ := TopologyByExample.LongLine
    exact («conditional_rule.wedge-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine)))
  have h126 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := propLogic66 (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine) (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h139 (fact5 branchAxiom1) (fact9 branchAxiom1) (fact75 branchAxiom1) (fact76 branchAxiom1)
  exact h126
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := by
  have h140 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h123 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := propLogic66 (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h140 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact67 branchAxiom1) (fact77 branchAxiom1)
  exact h123
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h143 : (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h142 : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic4 (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h143 (fact62 branchAxiom1)
  exact h142
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace TopologyByExample.Butterfly := by
  have h147 : (LocallyPathConnectedSpace TopologyByExample.Butterfly) → (LocallyConnectedSpace TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1
    let : LocallyPathConnectedSpace TopologyByExample.Butterfly := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.Butterfly)
  have h146 : LocallyConnectedSpace TopologyByExample.Butterfly := propLogic4 (LocallyConnectedSpace TopologyByExample.Butterfly) (LocallyPathConnectedSpace TopologyByExample.Butterfly) h147 (fact71 branchAxiom1)
  exact h146
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := by
  have h148 : ((LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) ↔ (LocallyConnectedSpace TopologyByExample.Butterfly)) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-locally-connected» (X := X) : (LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) ↔ (LocallyConnectedSpace TopologyByExample.Butterfly))
  have h145 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := propLogic53 (LocallyConnectedSpace TopologyByExample.Butterfly) (LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h148 (fact80 branchAxiom1)
  exact h145
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace TopologyByExample.LongLine := by
  have h151 : (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine) → (LocallyPathConnectedSpace TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace TopologyByExample.LongLine)
  have h150 : LocallyPathConnectedSpace TopologyByExample.LongLine := propLogic5 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine) (LocallyPathConnectedSpace TopologyByExample.LongLine) h151 (fact82 branchAxiom1)
  exact h150
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace TopologyByExample.LongLine := by
  have h152 : (LocallyPathConnectedSpace TopologyByExample.LongLine) → (LocallyConnectedSpace TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    let : LocallyPathConnectedSpace TopologyByExample.LongLine := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.LongLine)
  have h149 : LocallyConnectedSpace TopologyByExample.LongLine := propLogic4 (LocallyConnectedSpace TopologyByExample.LongLine) (LocallyPathConnectedSpace TopologyByExample.LongLine) h152 (fact83 branchAxiom1)
  exact h149
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := by
  have h153 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyConnectedSpace TopologyByExample.LongLine) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyConnectedSpace TopologyByExample.LongLine))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    let Y : Type _ := TopologyByExample.LongLine
    exact («conditional_rule.wedge-locally-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyConnectedSpace TopologyByExample.LongLine) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyConnectedSpace TopologyByExample.LongLine)))
  have h144 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := propLogic63 (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (LocallyConnectedSpace TopologyByExample.LongLine) (LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h153 (fact5 branchAxiom1) (fact9 branchAxiom1) (fact81 branchAxiom1) (fact84 branchAxiom1)
  exact h144
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := by
  have h154 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-locally-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h141 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := propLogic63 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h154 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact79 branchAxiom1) (fact85 branchAxiom1)
  exact h141
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := by
  have h158 : ((LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) ↔ (LocallyPathConnectedSpace TopologyByExample.Butterfly)) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-locally-path-connected» (X := X) : (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) ↔ (LocallyPathConnectedSpace TopologyByExample.Butterfly))
  have h157 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := propLogic53 (LocallyPathConnectedSpace TopologyByExample.Butterfly) (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h158 (fact71 branchAxiom1)
  exact h157
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := by
  have h159 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyPathConnectedSpace TopologyByExample.LongLine) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyPathConnectedSpace TopologyByExample.LongLine))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    let Y : Type _ := TopologyByExample.LongLine
    exact («conditional_rule.wedge-locally-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (LocallyPathConnectedSpace TopologyByExample.LongLine) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyPathConnectedSpace TopologyByExample.LongLine)))
  have h156 : LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := propLogic63 (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (LocallyPathConnectedSpace TopologyByExample.LongLine) (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h159 (fact5 branchAxiom1) (fact9 branchAxiom1) (fact87 branchAxiom1) (fact83 branchAxiom1)
  exact h156
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := by
  have h160 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-locally-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h155 : LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := propLogic63 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h160 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact62 branchAxiom1) (fact88 branchAxiom1)
  exact h155
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h163 : (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : T2Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h162 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic36 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h163 (fact0 branchAxiom1) (fact62 branchAxiom1)
  exact h162
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := by
  have h166 : (((TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly)) ∧ ((TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-locally-arc-connected» (X := X) : ((TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly)) ∧ ((TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h165 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) := propLogic81 (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h166 (fact69 branchAxiom1) (fact75 branchAxiom1)
  exact h165
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := by
  have h167 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    let Y : Type _ := TopologyByExample.LongLine
    exact («conditional_rule.wedge-locally-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine)))
  have h164 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := propLogic63 (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h167 (fact5 branchAxiom1) (fact9 branchAxiom1) (fact91 branchAxiom1) (fact82 branchAxiom1)
  exact h164
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := by
  have h168 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-locally-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h161 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := propLogic63 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h168 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact90 branchAxiom1) (fact92 branchAxiom1)
  exact h161
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace TopologyByExample.Butterfly := by
  have h175 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly) → (PreconnectedSpace TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Butterfly)
  have h174 : PreconnectedSpace TopologyByExample.Butterfly := propLogic4 (PreconnectedSpace TopologyByExample.Butterfly) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly) h175 (fact68 branchAxiom1)
  exact h174
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) := by
  have h176 : (PreconnectedSpace TopologyByExample.Butterfly) → (TotallyDisconnectedSpace TopologyByExample.Butterfly) → (DiscreteTopology TopologyByExample.Butterfly) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.Butterfly := h1
    let : TotallyDisconnectedSpace TopologyByExample.Butterfly := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Butterfly)
  have h173 : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) := propLogic24 (PreconnectedSpace TopologyByExample.Butterfly) (DiscreteTopology TopologyByExample.Butterfly) (TotallyDisconnectedSpace TopologyByExample.Butterfly) h176 (fact94 branchAxiom1) (fact73 branchAxiom1)
  exact h173
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := by
  have h177 : (((TotallyDisconnectedSpace TopologyByExample.Butterfly) → (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallyDisconnectedSpace TopologyByExample.Butterfly))) := by
    clear * -
    let X : Type _ := TopologyByExample.Butterfly
    exact («conditional_rule.open-extension-dispersion-point» (X := X) : ((TotallyDisconnectedSpace TopologyByExample.Butterfly) → (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))) ∧ ((TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TotallyDisconnectedSpace TopologyByExample.Butterfly)))
  have h172 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) := propLogic61 (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TotallyDisconnectedSpace TopologyByExample.Butterfly) h177 (fact95 branchAxiom1)
  exact h172
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := by
  have h178 : Nontrivial TopologyByExample.LongLine := inferInstance
  have h179 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PreconnectedSpace TopologyByExample.LongLine) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))) := by
    clear * - h178
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.Butterfly)
    let Y : Type _ := TopologyByExample.LongLine
    let : Nontrivial TopologyByExample.LongLine := h178
    exact («conditional_rule.wedge-not-biconnected-left» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) → (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) → (PreconnectedSpace TopologyByExample.LongLine) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)))))
  have h171 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := propLogic62 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (PreconnectedSpace TopologyByExample.LongLine) (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.HasClosedPoint TopologyByExample.LongLine) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) h179 (fact5 branchAxiom1) (fact9 branchAxiom1) (fact57 branchAxiom1) (fact59 branchAxiom1) (fact96 branchAxiom1)
  exact h171
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := by
  have h180 : (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))
  have h170 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := propLogic2 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) h180 (fact97 branchAxiom1)
  exact h170
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
  have h181 : Nontrivial (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  have h182 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * - h181
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    let : Nontrivial (TopologyByExample.NyikosArcSpace branchAxiom1) := h181
    exact («conditional_rule.wedge-not-biconnected-right» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h169 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := propLogic62 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) h182 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact56 branchAxiom1) (fact60 branchAxiom1) (fact98 branchAxiom1)
  exact h169
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
  have h184 : (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))
  have h183 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := propLogic2 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) h184 (fact99 branchAxiom1)
  exact h183
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : R0Space (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h189 : (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.t1-implies-r0» (X := X) : R0Space (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h188 : R0Space (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic4 (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h189 (fact1 branchAxiom1)
  exact h188
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h190 : (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : R0Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.normal-r0-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h187 : CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic7 (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h190 (fact39 branchAxiom1) (fact101 branchAxiom1)
  exact h187
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h192 : (IndiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : IndiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.indiscrete-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h191 : ¬(IndiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic3 (IndiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h192 (fact54 branchAxiom1)
  exact h191
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h193 : (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (IndiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := X) : IndiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h186 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic46 (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (IndiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h193 (fact102 branchAxiom1) (fact103 branchAxiom1)
  exact h186
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
  have h194 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-strongly-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h185 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := propLogic67 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h194 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact104 branchAxiom1)
  exact h185
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h199 : (TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.fully-t4-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h198 : ¬(TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic2 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h199 (fact53 branchAxiom1)
  exact h198
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h200 : (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-fully-t4» (X := X) : TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h197 : ¬(DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic3 (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h200 (fact106 branchAxiom1)
  exact h197
@[nolint unusedArguments]
theorem fact108 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h201 : (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h196 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic28 (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h201 (fact62 branchAxiom1) (fact107 branchAxiom1)
  exact h196
@[nolint unusedArguments]
theorem fact109 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
  have h202 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-totally-path-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h195 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := propLogic67 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h202 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact108 branchAxiom1)
  exact h195
@[nolint unusedArguments]
theorem fact110 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h205 : (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h204 : ¬(TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic24 (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h205 (fact56 branchAxiom1) (fact107 branchAxiom1)
  exact h204
@[nolint unusedArguments]
theorem fact111 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
  have h206 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-totally-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h203 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := propLogic67 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h206 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact110 branchAxiom1)
  exact h203
@[nolint unusedArguments]
theorem fact112 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h209 : (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h208 : ¬(TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic2 (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h209 (fact110 branchAxiom1)
  exact h208
@[nolint unusedArguments]
theorem fact113 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
  have h210 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-totally-separated» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h207 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := propLogic67 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h210 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact112 branchAxiom1)
  exact h207
@[nolint unusedArguments]
theorem fact114 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h213 : (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h212 : ¬(ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic24 (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h213 (fact79 branchAxiom1) (fact54 branchAxiom1)
  exact h212
@[nolint unusedArguments]
theorem fact115 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
  have h214 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-zero-dimensional» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h211 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := propLogic67 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h214 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact114 branchAxiom1)
  exact h211
@[nolint unusedArguments]
theorem fact116 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h217 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h216 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic37 (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h217 (fact90 branchAxiom1) (fact107 branchAxiom1)
  exact h216
@[nolint unusedArguments]
theorem fact117 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
  have h218 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-scattered» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h215 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := propLogic67 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h218 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact116 branchAxiom1)
  exact h215
@[nolint unusedArguments]
theorem fact118 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
  have h220 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-discrete» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h219 : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := propLogic70 (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h220 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact107 branchAxiom1)
  exact h219
@[nolint unusedArguments]
theorem fact119 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h223 : (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h222 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic3 (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h223 (fact54 branchAxiom1)
  exact h222
@[nolint unusedArguments]
theorem fact120 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
  have h224 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h221 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := propLogic67 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h224 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact119 branchAxiom1)
  exact h221
@[nolint unusedArguments]
theorem fact121 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h227 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h226 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic3 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h227 (fact119 branchAxiom1)
  exact h226
@[nolint unusedArguments]
theorem fact122 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
  have h228 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-completely-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h225 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := propLogic70 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h228 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact121 branchAxiom1)
  exact h225
@[nolint unusedArguments]
theorem fact123 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := by
  have h230 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)
    exact («conditional_rule.wedge-countably-metacompact» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))))
  have h229 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) := propLogic70 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h230 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact52 branchAxiom1)
  exact h229
end conditionalProof41
open conditionalProof41 in
theorem conditionalWitness41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ (¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ (¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ (¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ (¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ (¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) (TopologyByExample.LongLine))))) :=
  ⟨(fact19 branchAxiom1), (fact22 branchAxiom1), (fact25 branchAxiom1), (fact28 branchAxiom1), (fact31 branchAxiom1), (fact34 branchAxiom1), (fact37 branchAxiom1), (fact44 branchAxiom1), (fact51 branchAxiom1), (fact55 branchAxiom1), (fact61 branchAxiom1), (fact66 branchAxiom1), (fact78 branchAxiom1), (fact86 branchAxiom1), (fact89 branchAxiom1), (fact93 branchAxiom1), (fact99 branchAxiom1), (fact100 branchAxiom1), (fact105 branchAxiom1), (fact109 branchAxiom1), (fact111 branchAxiom1), (fact113 branchAxiom1), (fact115 branchAxiom1), (fact117 branchAxiom1), (fact118 branchAxiom1), (fact120 branchAxiom1), (fact122 branchAxiom1), (fact123 branchAxiom1)⟩

namespace conditionalProof48
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h3 : (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.totally-path-disconnected-implies-t1» (X := X) : T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h2 : T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic4 (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h3 (fact0 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h4 : (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h1 : T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic4 (T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h4 (fact1 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h11 : (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h10 : CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic4 (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h11 (fact3 branchAxiom1)
  exact h10
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h12 : (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h9 : NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic5 (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h12 (fact4 branchAxiom1)
  exact h9
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h14 : (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-r0» (X := X) : R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h13 : R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic5 (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h14 (fact3 branchAxiom1)
  exact h13
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h15 : (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1 h2
    let : NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    let : R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h2
    exact («conditional_rule.normal-r0-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h8 : CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic7 (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h15 (fact5 branchAxiom1) (fact6 branchAxiom1)
  exact h8
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h16 : (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    let : T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h7 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic43 (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h16 (fact7 branchAxiom1) (fact2 branchAxiom1)
  exact h7
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h17 : (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h6 : T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic5 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h17 (fact8 branchAxiom1)
  exact h6
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h18 : (T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h5 : T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic4 (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h18 (fact9 branchAxiom1)
  exact h5
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h20 : (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (RegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h19 : RegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic5 (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (RegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h20 (fact7 branchAxiom1)
  exact h19
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_biconnectedSpace
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Subsingleton (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h23 : (Subsingleton (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.BiconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : Subsingleton (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h22 : ¬(Subsingleton (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic2 (TopologyByExample.BiconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Subsingleton (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h23 (fact13 branchAxiom1)
  exact h22
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h24 : (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (Subsingleton (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h2
    exact («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h21 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic72 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Subsingleton (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h24 (fact0 branchAxiom1) (fact14 branchAxiom1)
  exact h21
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h26 : (TopologyByExample.ArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : TopologyByExample.ArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h25 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic3 (TopologyByExample.ArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h26 (fact15 branchAxiom1)
  exact h25
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_locallyConnectedSpace
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h28 : (LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h27 : ¬(LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic2 (LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h28 (fact17 branchAxiom1)
  exact h27
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h30 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h29 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic3 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h30 (fact18 branchAxiom1)
  exact h29
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h32 : (TopologyByExample.HasDispersionPoint (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.BiconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h31 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic2 (TopologyByExample.BiconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.HasDispersionPoint (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h32 (fact13 branchAxiom1)
  exact h31
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h35 : (TopologyByExample.UltraconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : TopologyByExample.UltraconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h34 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic2 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.UltraconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h35 (fact15 branchAxiom1)
  exact h34
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h36 : (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.UltraconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1 h2
    let : NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h2
    exact («conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h33 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic20 (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.UltraconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h36 (fact5 branchAxiom1) (fact21 branchAxiom1)
  exact h33
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h39 : (DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h38 : ¬(DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic3 (DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h39 (fact17 branchAxiom1)
  exact h38
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h40 : (PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h37 : ¬(TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic24 (PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h40 (fact12 branchAxiom1) (fact23 branchAxiom1)
  exact h37
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h42 : (TotallySeparatedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h41 : ¬(TotallySeparatedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic2 (TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h42 (fact24 branchAxiom1)
  exact h41
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_separableSpace
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h46 : (SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.second-countable-implies-separable» (X := X) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h45 : ¬(SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic3 (SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h46 (fact26 branchAxiom1)
  exact h45
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h47 : (IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.indiscrete-implies-second-countable» (X := X) : SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h44 : ¬(IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic3 (IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h47 (fact27 branchAxiom1)
  exact h44
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h48 : (PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    let : ZeroDimensionalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h2
    exact («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := X) : IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h43 : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic24 (PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h48 (fact12 branchAxiom1) (fact28 branchAxiom1)
  exact h43
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h50 : (TopologyByExample.ScatteredSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1 h2
    let : TopologyByExample.ScatteredSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    let : T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h49 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic21 (TopologyByExample.ScatteredSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h50 (fact1 branchAxiom1) (fact24 branchAxiom1)
  exact h49
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h54 : (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.compact-implies-countably-compact» (X := X) : CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h53 : CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic5 (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h54 (fact31 branchAxiom1)
  exact h53
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h55 : (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1 h2
    let : CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    let : TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h2
    exact («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := X) : SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h52 : ¬(TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic24 (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h55 (fact32 branchAxiom1) (fact27 branchAxiom1)
  exact h52
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h56 : (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := X) : TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h51 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic3 (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h56 (fact33 branchAxiom1)
  exact h51
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h58 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h57 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic3 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h58 (fact34 branchAxiom1)
  exact h57
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h61 : (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h60 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic4 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h61 (fact3 branchAxiom1)
  exact h60
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h62 : (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h59 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic4 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h62 (fact36 branchAxiom1)
  exact h59
end conditionalProof48
open conditionalProof48 in
theorem conditionalWitness48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (RegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  ⟨(fact2 branchAxiom1), (fact1 branchAxiom1), (fact10 branchAxiom1), (fact9 branchAxiom1), (fact8 branchAxiom1), (fact11 branchAxiom1), (fact7 branchAxiom1), (fact5 branchAxiom1), (fact4 branchAxiom1), (fact3 branchAxiom1), (fact12 branchAxiom1), (fact15 branchAxiom1), (fact16 branchAxiom1), (fact17 branchAxiom1), (fact18 branchAxiom1), (fact19 branchAxiom1), (fact13 branchAxiom1), (fact20 branchAxiom1), (fact22 branchAxiom1), (fact0 branchAxiom1), (fact24 branchAxiom1), (fact25 branchAxiom1), (fact29 branchAxiom1), (fact30 branchAxiom1), (fact23 branchAxiom1), (fact34 branchAxiom1), (fact35 branchAxiom1), (fact37 branchAxiom1)⟩

end TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCovering01
