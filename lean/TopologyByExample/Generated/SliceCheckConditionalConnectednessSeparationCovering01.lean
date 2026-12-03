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
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DoubledDiscreteReals
public import TopologyByExample.Spaces.GoodManifoldConstruction
public import TopologyByExample.Spaces.GoodManifoldProperties
public import TopologyByExample.Spaces.MysiorPlane
public import TopologyByExample.Spaces.MysiorPlaneCovering
public import TopologyByExample.Spaces.NyikosDowker
public import TopologyByExample.Spaces.NyikosPublicationResults
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.SuslinCantorCone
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

namespace conditionalProof0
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
  have h1 : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic0 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h2 (fact0 branchAxiom1)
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
  have h3 : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic1 (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h4 (fact2 branchAxiom1)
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
  have h6 : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic4 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h7 (fact2 branchAxiom1) (fact4 branchAxiom1)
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
  have h5 : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic5 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h8 (fact1 branchAxiom1) (fact5 branchAxiom1)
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
  have h10 : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic1 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h11 (fact7 branchAxiom1)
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
  have h9 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic6 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h12 (fact8 branchAxiom1) (fact1 branchAxiom1)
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
  have h13 : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic0 (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h14 (fact10 branchAxiom1)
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
  have h16 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic7 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h17 (fact12 branchAxiom1)
  exact h16
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h18 : (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h15 : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic7 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h18 (fact13 branchAxiom1)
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
  have h20 : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic20 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h21 (fact0 branchAxiom1) (fact3 branchAxiom1)
  exact h20
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h24 : (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.fully-t4-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h23 : ¬(TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic7 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h24 (fact13 branchAxiom1)
  exact h23
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h25 : (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-fully-t4» (X := X) : TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h22 : ¬(DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic10 (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h25 (fact16 branchAxiom1)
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
  have h19 : ¬(PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic11 (PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h26 (fact15 branchAxiom1) (fact17 branchAxiom1)
  exact h19
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h28 : (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h27 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic7 (PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h28 (fact18 branchAxiom1)
  exact h27
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Subsingleton (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h31 : (Subsingleton (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : Subsingleton (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.subsingleton-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h30 : ¬(Subsingleton (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic7 (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Subsingleton (TopologyByExample.NyikosDowker.Space branchAxiom1)) h31 (fact17 branchAxiom1)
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
  have h29 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic63 (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Subsingleton (TopologyByExample.NyikosDowker.Space branchAxiom1)) h32 (fact0 branchAxiom1) (fact20 branchAxiom1)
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
  have h33 : ¬(LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic11 (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h34 (fact7 branchAxiom1) (fact14 branchAxiom1)
  exact h33
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h36 : (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h35 : ¬(LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic7 (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h36 (fact22 branchAxiom1)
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
  have h37 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic12 (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h38 (fact0 branchAxiom1) (fact17 branchAxiom1)
  exact h37
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h40 : (TopologyByExample.BiconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologyByExample.BiconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.biconnected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h39 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic10 (TopologyByExample.BiconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h40 (fact18 branchAxiom1)
  exact h39
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h42 : (TopologyByExample.HasDispersionPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.BiconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h41 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic7 (TopologyByExample.BiconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.HasDispersionPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) h42 (fact25 branchAxiom1)
  exact h41
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h45 : (IndiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : IndiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.indiscrete-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h44 : ¬(IndiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic10 (IndiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h45 (fact14 branchAxiom1)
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
  have h43 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic13 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (IndiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h46 (fact8 branchAxiom1) (fact27 branchAxiom1)
  exact h43
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h48 : (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h47 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic0 (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h48 (fact15 branchAxiom1)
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
  have h49 : TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic21 (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h50 (fact7 branchAxiom1) (fact1 branchAxiom1)
  exact h49
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h52 : (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h51 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic10 (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h52 (fact14 branchAxiom1)
  exact h51
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h54 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h53 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic10 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h54 (fact31 branchAxiom1)
  exact h53
end conditionalProof0
open conditionalProof0 in
theorem conditionalWitness0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (¬(DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  ⟨(fact1 branchAxiom1), (fact3 branchAxiom1), (fact2 branchAxiom1), (fact6 branchAxiom1), (fact9 branchAxiom1), (fact5 branchAxiom1), (fact8 branchAxiom1), (fact11 branchAxiom1), (fact10 branchAxiom1), (fact14 branchAxiom1), (fact18 branchAxiom1), (fact19 branchAxiom1), (fact21 branchAxiom1), (fact22 branchAxiom1), (fact23 branchAxiom1), (fact24 branchAxiom1), (fact25 branchAxiom1), (fact26 branchAxiom1), (fact28 branchAxiom1), (fact29 branchAxiom1), (fact15 branchAxiom1), (fact30 branchAxiom1), (fact7 branchAxiom1), (fact0 branchAxiom1), (fact17 branchAxiom1), (fact31 branchAxiom1), (fact32 branchAxiom1), (fact12 branchAxiom1)⟩

namespace conditionalProof5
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
  have h2 : T0Space TopologyByExample.MysiorPlane := propLogic1 (T0Space TopologyByExample.MysiorPlane) (T1Space TopologyByExample.MysiorPlane) h3 (fact0 branchAxiom1)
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
  have h4 : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic0 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h5 (fact2 branchAxiom1)
  exact h4
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h6 : ((T0Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T0Space TopologyByExample.MysiorPlane) ∧ (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T0Space TopologyByExample.MysiorPlane) ∧ (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h1 : T0Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (T0Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (T0Space TopologyByExample.MysiorPlane) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h6 (fact1 branchAxiom1) (fact3 branchAxiom1)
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
  have h8 : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic1 (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h9 (fact5 branchAxiom1)
  exact h8
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h10 : ((T1Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T1Space TopologyByExample.MysiorPlane) ∧ (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T1Space TopologyByExample.MysiorPlane) ∧ (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h7 : T1Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (T1Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (T1Space TopologyByExample.MysiorPlane) (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h10 (fact0 branchAxiom1) (fact6 branchAxiom1)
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
  have h13 : TotallySeparatedSpace TopologyByExample.MysiorPlane := propLogic21 (T0Space TopologyByExample.MysiorPlane) (TotallySeparatedSpace TopologyByExample.MysiorPlane) (ZeroDimensionalSpace TopologyByExample.MysiorPlane) h14 (fact8 branchAxiom1) (fact1 branchAxiom1)
  exact h13
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.MysiorPlane := by
  have h15 : (TotallySeparatedSpace TopologyByExample.MysiorPlane) → (T2Space TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : TotallySeparatedSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space TopologyByExample.MysiorPlane)
  have h12 : T2Space TopologyByExample.MysiorPlane := propLogic1 (T2Space TopologyByExample.MysiorPlane) (TotallySeparatedSpace TopologyByExample.MysiorPlane) h15 (fact9 branchAxiom1)
  exact h12
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h16 : ((T2Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T2Space TopologyByExample.MysiorPlane) ∧ (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T2Space TopologyByExample.MysiorPlane) ∧ (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h11 : T2Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (T2Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (T2Space TopologyByExample.MysiorPlane) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h16 (fact10 branchAxiom1) (fact5 branchAxiom1)
  exact h11
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space TopologyByExample.MysiorPlane := by
  have h19 : (TotallySeparatedSpace TopologyByExample.MysiorPlane) → (T25Space TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : TotallySeparatedSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.totally-separated-implies-urysohn» (X := X) : T25Space TopologyByExample.MysiorPlane)
  have h18 : T25Space TopologyByExample.MysiorPlane := propLogic0 (TotallySeparatedSpace TopologyByExample.MysiorPlane) (T25Space TopologyByExample.MysiorPlane) h19 (fact9 branchAxiom1)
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
  have h21 : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic4 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h22 (fact5 branchAxiom1) (fact13 branchAxiom1)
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
  have h20 : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic5 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h23 (fact3 branchAxiom1) (fact14 branchAxiom1)
  exact h20
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h24 : ((T25Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T25Space TopologyByExample.MysiorPlane) ∧ (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-urysohn» (X := X) (Y := Y) : (T25Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T25Space TopologyByExample.MysiorPlane) ∧ (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h17 : T25Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (T25Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (T25Space TopologyByExample.MysiorPlane) (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h24 (fact12 branchAxiom1) (fact15 branchAxiom1)
  exact h17
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace TopologyByExample.MysiorPlane := by
  have h28 : (ZeroDimensionalSpace TopologyByExample.MysiorPlane) → (CompletelyRegularSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : ZeroDimensionalSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.MysiorPlane)
  have h27 : CompletelyRegularSpace TopologyByExample.MysiorPlane := propLogic1 (CompletelyRegularSpace TopologyByExample.MysiorPlane) (ZeroDimensionalSpace TopologyByExample.MysiorPlane) h28 (fact8 branchAxiom1)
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
  have h26 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MysiorPlane := propLogic6 (CompletelyRegularSpace TopologyByExample.MysiorPlane) (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MysiorPlane) (T0Space TopologyByExample.MysiorPlane) h29 (fact17 branchAxiom1) (fact1 branchAxiom1)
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
  have h30 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic6 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h33 (fact20 branchAxiom1) (fact3 branchAxiom1)
  exact h30
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h34 : ((TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MysiorPlane) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-functionally-hausdorff» (X := X) (Y := Y) : (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MysiorPlane) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h25 : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MysiorPlane) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h34 (fact18 branchAxiom1) (fact21 branchAxiom1)
  exact h25
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace TopologyByExample.MysiorPlane := by
  have h37 : (CompletelyRegularSpace TopologyByExample.MysiorPlane) → (RegularSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : CompletelyRegularSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace TopologyByExample.MysiorPlane)
  have h36 : RegularSpace TopologyByExample.MysiorPlane := propLogic0 (CompletelyRegularSpace TopologyByExample.MysiorPlane) (RegularSpace TopologyByExample.MysiorPlane) h37 (fact17 branchAxiom1)
  exact h36
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h38 : ((RegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (RegularSpace TopologyByExample.MysiorPlane) ∧ (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-regular» (X := X) (Y := Y) : (RegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (RegularSpace TopologyByExample.MysiorPlane) ∧ (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h35 : RegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (RegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (RegularSpace TopologyByExample.MysiorPlane) (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h38 (fact23 branchAxiom1) (fact14 branchAxiom1)
  exact h35
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h40 : ((CompletelyRegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CompletelyRegularSpace TopologyByExample.MysiorPlane) ∧ (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CompletelyRegularSpace TopologyByExample.MysiorPlane) ∧ (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h39 : CompletelyRegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (CompletelyRegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (CompletelyRegularSpace TopologyByExample.MysiorPlane) (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h40 (fact17 branchAxiom1) (fact20 branchAxiom1)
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
  have h41 : ¬(NormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (NormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (NormalSpace TopologyByExample.MysiorPlane) (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h42 (fact26 branchAxiom1)
  exact h41
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace TopologyByExample.MysiorPlane) := by
  have h45 : (CompletelyNormalSpace TopologyByExample.MysiorPlane) → (NormalSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : CompletelyNormalSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace TopologyByExample.MysiorPlane)
  have h44 : ¬(CompletelyNormalSpace TopologyByExample.MysiorPlane) := propLogic10 (CompletelyNormalSpace TopologyByExample.MysiorPlane) (NormalSpace TopologyByExample.MysiorPlane) h45 (fact26 branchAxiom1)
  exact h44
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h46 : ((CompletelyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CompletelyNormalSpace TopologyByExample.MysiorPlane) ∧ (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-completely-normal» (X := X) (Y := Y) : (CompletelyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CompletelyNormalSpace TopologyByExample.MysiorPlane) ∧ (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h43 : ¬(CompletelyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (CompletelyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (CompletelyNormalSpace TopologyByExample.MysiorPlane) (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h46 (fact28 branchAxiom1)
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
  have h48 : ¬(PerfectlyNormalSpace TopologyByExample.MysiorPlane) := propLogic7 (TopologyByExample.CountablyParacompactSpace TopologyByExample.MysiorPlane) (PerfectlyNormalSpace TopologyByExample.MysiorPlane) h49 (fact30 branchAxiom1)
  exact h48
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h50 : ((PerfectlyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (PerfectlyNormalSpace TopologyByExample.MysiorPlane) ∧ (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-perfectly-normal» (X := X) (Y := Y) : (PerfectlyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (PerfectlyNormalSpace TopologyByExample.MysiorPlane) ∧ (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h47 : ¬(PerfectlyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (PerfectlyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (PerfectlyNormalSpace TopologyByExample.MysiorPlane) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h50 (fact31 branchAxiom1)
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
  have h51 : ¬(PreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic9 (PreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h54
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
  have h55 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic9 (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h58
  exact h55
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h60 : (TopologyByExample.ArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := (TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)
    intro h1
    let : TopologyByExample.ArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h59 : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic10 (TopologyByExample.ArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h60 (fact34 branchAxiom1)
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
  have h62 : ¬(LocallyConnectedSpace TopologyByExample.MysiorPlane) := propLogic11 (LocallyConnectedSpace TopologyByExample.MysiorPlane) (PerfectlyNormalSpace TopologyByExample.MysiorPlane) (ZeroDimensionalSpace TopologyByExample.MysiorPlane) h63 (fact8 branchAxiom1) (fact31 branchAxiom1)
  exact h62
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h64 : ((LocallyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (LocallyConnectedSpace TopologyByExample.MysiorPlane) ∧ (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-locally-connected» (X := X) (Y := Y) : (LocallyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (LocallyConnectedSpace TopologyByExample.MysiorPlane) ∧ (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h61 : ¬(LocallyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (LocallyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (LocallyConnectedSpace TopologyByExample.MysiorPlane) (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h64 (fact36 branchAxiom1)
  exact h61
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace TopologyByExample.MysiorPlane) := by
  have h67 : (LocallyPathConnectedSpace TopologyByExample.MysiorPlane) → (LocallyConnectedSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : LocallyPathConnectedSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.MysiorPlane)
  have h66 : ¬(LocallyPathConnectedSpace TopologyByExample.MysiorPlane) := propLogic7 (LocallyConnectedSpace TopologyByExample.MysiorPlane) (LocallyPathConnectedSpace TopologyByExample.MysiorPlane) h67 (fact36 branchAxiom1)
  exact h66
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h68 : ((LocallyPathConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (LocallyPathConnectedSpace TopologyByExample.MysiorPlane) ∧ (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-locally-path-connected» (X := X) (Y := Y) : (LocallyPathConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (LocallyPathConnectedSpace TopologyByExample.MysiorPlane) ∧ (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h65 : ¬(LocallyPathConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (LocallyPathConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (LocallyPathConnectedSpace TopologyByExample.MysiorPlane) (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h68 (fact38 branchAxiom1)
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
  have h70 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MysiorPlane) := propLogic12 (DiscreteTopology TopologyByExample.MysiorPlane) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MysiorPlane) (TopologyByExample.ScatteredSpace TopologyByExample.MysiorPlane) h71 (fact40 branchAxiom1) (fact41 branchAxiom1)
  exact h70
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h72 : ((TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MysiorPlane) ∧ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-locally-arc-connected» (X := X) (Y := Y) : (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MysiorPlane) ∧ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h69 : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MysiorPlane) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h72 (fact42 branchAxiom1)
  exact h69
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h74 : (TopologyByExample.BiconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (PreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := (TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)
    intro h1
    let : TopologyByExample.BiconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := h1
    exact («conditional_rule.biconnected-implies-connected» (X := X) : PreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h73 : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic10 (TopologyByExample.BiconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (PreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h74 (fact33 branchAxiom1)
  exact h73
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h76 : (TopologyByExample.HasDispersionPoint ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (TopologyByExample.BiconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := (TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)
    intro h1
    let : TopologyByExample.HasDispersionPoint ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h75 : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic7 (TopologyByExample.BiconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.HasDispersionPoint ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h76 (fact44 branchAxiom1)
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
  have h77 : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic9 (TopologyByExample.StronglyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) h80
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
  have h83 : TotallyDisconnectedSpace TopologyByExample.MysiorPlane := propLogic20 (TopologyByExample.ScatteredSpace TopologyByExample.MysiorPlane) (T1Space TopologyByExample.MysiorPlane) (TotallyDisconnectedSpace TopologyByExample.MysiorPlane) h84 (fact40 branchAxiom1) (fact0 branchAxiom1)
  exact h83
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MysiorPlane := by
  have h85 : (TotallyDisconnectedSpace TopologyByExample.MysiorPlane) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MysiorPlane)
  have h82 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MysiorPlane := propLogic0 (TotallyDisconnectedSpace TopologyByExample.MysiorPlane) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MysiorPlane) h85 (fact47 branchAxiom1)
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
  have h87 : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic20 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h88 (fact2 branchAxiom1) (fact6 branchAxiom1)
  exact h87
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h89 : (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h86 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic0 (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h89 (fact49 branchAxiom1)
  exact h86
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h90 : ((TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MysiorPlane) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-totally-path-disconnected» (X := X) (Y := Y) : (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MysiorPlane) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h81 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MysiorPlane) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h90 (fact48 branchAxiom1) (fact50 branchAxiom1)
  exact h81
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h92 : ((TotallyDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TotallyDisconnectedSpace TopologyByExample.MysiorPlane) ∧ (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-totally-disconnected» (X := X) (Y := Y) : (TotallyDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TotallyDisconnectedSpace TopologyByExample.MysiorPlane) ∧ (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h91 : TotallyDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (TotallyDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TotallyDisconnectedSpace TopologyByExample.MysiorPlane) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h92 (fact47 branchAxiom1) (fact49 branchAxiom1)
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
  have h94 : TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic21 (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h95 (fact19 branchAxiom1) (fact3 branchAxiom1)
  exact h94
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h96 : ((TotallySeparatedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TotallySeparatedSpace TopologyByExample.MysiorPlane) ∧ (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TotallySeparatedSpace TopologyByExample.MysiorPlane) ∧ (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h93 : TotallySeparatedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (TotallySeparatedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TotallySeparatedSpace TopologyByExample.MysiorPlane) (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h96 (fact9 branchAxiom1) (fact53 branchAxiom1)
  exact h93
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h98 : ((ZeroDimensionalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (ZeroDimensionalSpace TopologyByExample.MysiorPlane) ∧ (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-zero-dimensional» (X := X) (Y := Y) : (ZeroDimensionalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (ZeroDimensionalSpace TopologyByExample.MysiorPlane) ∧ (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h97 : ZeroDimensionalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (ZeroDimensionalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (ZeroDimensionalSpace TopologyByExample.MysiorPlane) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h98 (fact8 branchAxiom1) (fact19 branchAxiom1)
  exact h97
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h100 : ((TopologyByExample.ScatteredSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.MysiorPlane) ∧ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-scattered» (X := X) (Y := Y) : (TopologyByExample.ScatteredSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.MysiorPlane) ∧ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h99 : TopologyByExample.ScatteredSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic3 (TopologyByExample.ScatteredSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.ScatteredSpace TopologyByExample.MysiorPlane) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h100 (fact40 branchAxiom1) (fact2 branchAxiom1)
  exact h99
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h102 : ((DiscreteTopology ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (DiscreteTopology TopologyByExample.MysiorPlane) ∧ (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (DiscreteTopology TopologyByExample.MysiorPlane) ∧ (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h101 : ¬(DiscreteTopology ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (DiscreteTopology ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (DiscreteTopology TopologyByExample.MysiorPlane) (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) h102 (fact41 branchAxiom1)
  exact h101
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane) := by
  have h105 : (TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane) → (PerfectlyNormalSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.MysiorPlane)
  have h104 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane) := propLogic10 (TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane) (PerfectlyNormalSpace TopologyByExample.MysiorPlane) h105 (fact31 branchAxiom1)
  exact h104
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h106 : ((TopologicalSpace.MetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h103 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (TopologicalSpace.MetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h106 (fact58 branchAxiom1)
  exact h103
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MysiorPlane) := by
  have h109 : (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MysiorPlane) → (TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane)
  have h108 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MysiorPlane) := propLogic10 (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MysiorPlane) (TopologicalSpace.MetrizableSpace TopologyByExample.MysiorPlane) h109 (fact58 branchAxiom1)
  exact h108
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
  have h110 : ((TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MysiorPlane) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    let Y : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    exact («conditional_rule.sum-completely-metrizable» (X := X) (Y := Y) : (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MysiorPlane) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))
  have h107 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic8 (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MysiorPlane) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h110 (fact60 branchAxiom1)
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
  have h111 : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) := propLogic15 (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.CountablyMetacompactSpace TopologyByExample.MysiorPlane) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h112 (fact62 branchAxiom1)
  exact h111
end conditionalProof5
open conditionalProof5 in
theorem conditionalWitness5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T0Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T1Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T2Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T25Space ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (RegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (CompletelyRegularSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(NormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TotallyDisconnectedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TotallySeparatedSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (ZeroDimensionalSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(DiscreteTopology ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.MysiorPlane) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  ⟨(fact4 branchAxiom1), (fact7 branchAxiom1), (fact11 branchAxiom1), (fact16 branchAxiom1), (fact22 branchAxiom1), (fact24 branchAxiom1), (fact25 branchAxiom1), (fact27 branchAxiom1), (fact29 branchAxiom1), (fact32 branchAxiom1), (fact33 branchAxiom1), (fact34 branchAxiom1), (fact35 branchAxiom1), (fact37 branchAxiom1), (fact39 branchAxiom1), (fact43 branchAxiom1), (fact44 branchAxiom1), (fact45 branchAxiom1), (fact46 branchAxiom1), (fact51 branchAxiom1), (fact52 branchAxiom1), (fact54 branchAxiom1), (fact55 branchAxiom1), (fact56 branchAxiom1), (fact57 branchAxiom1), (fact59 branchAxiom1), (fact61 branchAxiom1), (fact63 branchAxiom1)⟩

namespace conditionalProof6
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
  have h3 : ¬(T0Space (WithTopology Bool ⊤)) := propLogic17 (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) h7 (fact0 branchAxiom1) (fact1 branchAxiom1)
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
  have h2 : ¬(T0Space (ℕ × WithTopology Bool ⊤)) := propLogic59 (T0Space (WithTopology Bool ⊤)) (T0Space ℕ) (T0Space (ℕ × WithTopology Bool ⊤)) h12 (fact2 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h13 : ((T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T0Space (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T0Space (ℕ × WithTopology Bool ⊤)))
  have h1 : ¬(T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic15 (T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (ℕ × WithTopology Bool ⊤)) h13 (fact3 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (WithTopology Bool ⊤)) := by
  have h17 : (T1Space (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : T1Space (WithTopology Bool ⊤) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (WithTopology Bool ⊤))
  have h16 : ¬(T1Space (WithTopology Bool ⊤)) := propLogic7 (T0Space (WithTopology Bool ⊤)) (T1Space (WithTopology Bool ⊤)) h17 (fact2 branchAxiom1)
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
  have h15 : ¬(T1Space (ℕ × WithTopology Bool ⊤)) := propLogic59 (T1Space (WithTopology Bool ⊤)) (T1Space ℕ) (T1Space (ℕ × WithTopology Bool ⊤)) h22 (fact5 branchAxiom1)
  exact h15
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h23 : ((T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T1Space (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T1Space (ℕ × WithTopology Bool ⊤)))
  have h14 : ¬(T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic15 (T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T1Space (ℕ × WithTopology Bool ⊤)) h23 (fact6 branchAxiom1)
  exact h14
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) := by
  have h28 : (IndiscreteTopology (WithTopology Bool ⊤)) → (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤))
  have h27 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) := propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) h28 (fact0 branchAxiom1)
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
  have h29 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) := propLogic16 (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) (Countable (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) h30 (fact9 branchAxiom1) (fact1 branchAxiom1)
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
  have h26 : ¬(T2Space (WithTopology Bool ⊤)) := propLogic35 (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) (T2Space (WithTopology Bool ⊤)) h31 (fact8 branchAxiom1) (fact10 branchAxiom1)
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
  have h25 : ¬(T2Space (ℕ × WithTopology Bool ⊤)) := propLogic59 (T2Space (WithTopology Bool ⊤)) (T2Space ℕ) (T2Space (ℕ × WithTopology Bool ⊤)) h36 (fact11 branchAxiom1)
  exact h25
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h37 : ((T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T2Space (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T2Space (ℕ × WithTopology Bool ⊤)))
  have h24 : ¬(T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic15 (T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (ℕ × WithTopology Bool ⊤)) h37 (fact12 branchAxiom1)
  exact h24
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (WithTopology Bool ⊤)) := by
  have h41 : (T25Space (WithTopology Bool ⊤)) → (T2Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : T25Space (WithTopology Bool ⊤) := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space (WithTopology Bool ⊤))
  have h40 : ¬(T25Space (WithTopology Bool ⊤)) := propLogic7 (T2Space (WithTopology Bool ⊤)) (T25Space (WithTopology Bool ⊤)) h41 (fact11 branchAxiom1)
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
  have h39 : ¬(T25Space (ℕ × WithTopology Bool ⊤)) := propLogic59 (T25Space (WithTopology Bool ⊤)) (T25Space ℕ) (T25Space (ℕ × WithTopology Bool ⊤)) h46 (fact14 branchAxiom1)
  exact h39
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h47 : ((T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T25Space (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-urysohn» (X := X) (Y := Y) : (T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (T25Space (ℕ × WithTopology Bool ⊤)))
  have h38 : ¬(T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic15 (T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T25Space (ℕ × WithTopology Bool ⊤)) h47 (fact15 branchAxiom1)
  exact h38
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreirreducibleSpace (WithTopology Bool ⊤) := by
  have h53 : (IndiscreteTopology (WithTopology Bool ⊤)) → (PreirreducibleSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-hyperconnected» (X := X) : PreirreducibleSpace (WithTopology Bool ⊤))
  have h52 : PreirreducibleSpace (WithTopology Bool ⊤) := propLogic1 (PreirreducibleSpace (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) h53 (fact0 branchAxiom1)
  exact h52
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) := by
  have h54 : (PreirreducibleSpace (WithTopology Bool ⊤)) → (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : PreirreducibleSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤))
  have h51 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) := propLogic0 (PreirreducibleSpace (WithTopology Bool ⊤)) (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) h54 (fact17 branchAxiom1)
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
  have h50 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) := propLogic16 (TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) h55 (fact18 branchAxiom1) (fact1 branchAxiom1)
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
  have h49 : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)) := propLogic59 (TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) (TopologyByExample.FunctionallyHausdorffSpace ℕ) (TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)) h60 (fact19 branchAxiom1)
  exact h49
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h61 : ((TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-functionally-hausdorff» (X := X) (Y := Y) : (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)))
  have h48 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic15 (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)) h61 (fact20 branchAxiom1)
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
  have h63 : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic4 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h64 (fact22 branchAxiom1) (fact23 branchAxiom1)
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
  have h67 : TopologicalSpace.MetrizableSpace ℕ := propLogic0 (DiscreteTopology ℕ) (TopologicalSpace.MetrizableSpace ℕ) h69 (fact25 branchAxiom1)
  exact h67
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ℕ := by
  have h70 : (TopologicalSpace.MetrizableSpace ℕ) → (RegularSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℕ := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace ℕ)
  have h66 : RegularSpace ℕ := propLogic0 (TopologicalSpace.MetrizableSpace ℕ) (RegularSpace ℕ) h70 (fact26 branchAxiom1)
  exact h66
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (WithTopology Bool ⊤) := by
  have h74 : (IndiscreteTopology (WithTopology Bool ⊤)) → (ZeroDimensionalSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace (WithTopology Bool ⊤))
  have h73 : ZeroDimensionalSpace (WithTopology Bool ⊤) := propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) h74 (fact0 branchAxiom1)
  exact h73
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (WithTopology Bool ⊤) := by
  have h75 : (ZeroDimensionalSpace (WithTopology Bool ⊤)) → (CompletelyRegularSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : ZeroDimensionalSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace (WithTopology Bool ⊤))
  have h72 : CompletelyRegularSpace (WithTopology Bool ⊤) := propLogic1 (CompletelyRegularSpace (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) h75 (fact28 branchAxiom1)
  exact h72
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (WithTopology Bool ⊤) := by
  have h76 : (CompletelyRegularSpace (WithTopology Bool ⊤)) → (RegularSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : CompletelyRegularSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (WithTopology Bool ⊤))
  have h71 : RegularSpace (WithTopology Bool ⊤) := propLogic0 (CompletelyRegularSpace (WithTopology Bool ⊤)) (RegularSpace (WithTopology Bool ⊤)) h76 (fact29 branchAxiom1)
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
  have h65 : RegularSpace (ℕ × WithTopology Bool ⊤) := propLogic5 (RegularSpace (WithTopology Bool ⊤)) (RegularSpace ℕ) (RegularSpace (ℕ × WithTopology Bool ⊤)) h77 (fact27 branchAxiom1) (fact30 branchAxiom1)
  exact h65
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := by
  have h78 : ((RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (RegularSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-regular» (X := X) (Y := Y) : (RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (RegularSpace (ℕ × WithTopology Bool ⊤)))
  have h62 : RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := propLogic3 (RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (RegularSpace (ℕ × WithTopology Bool ⊤)) h78 (fact24 branchAxiom1) (fact31 branchAxiom1)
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
  have h80 : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic1 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h81 (fact33 branchAxiom1)
  exact h80
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ℕ := by
  have h85 : (DiscreteTopology ℕ) → (ZeroDimensionalSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : DiscreteTopology ℕ := h1
    exact («conditional_rule.discrete-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace ℕ)
  have h84 : ZeroDimensionalSpace ℕ := propLogic0 (DiscreteTopology ℕ) (ZeroDimensionalSpace ℕ) h85 (fact25 branchAxiom1)
  exact h84
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ℕ := by
  have h86 : (ZeroDimensionalSpace ℕ) → (CompletelyRegularSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : ZeroDimensionalSpace ℕ := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace ℕ)
  have h83 : CompletelyRegularSpace ℕ := propLogic1 (CompletelyRegularSpace ℕ) (ZeroDimensionalSpace ℕ) h86 (fact35 branchAxiom1)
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
  have h82 : CompletelyRegularSpace (ℕ × WithTopology Bool ⊤) := propLogic5 (CompletelyRegularSpace (WithTopology Bool ⊤)) (CompletelyRegularSpace ℕ) (CompletelyRegularSpace (ℕ × WithTopology Bool ⊤)) h87 (fact36 branchAxiom1) (fact29 branchAxiom1)
  exact h82
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := by
  have h88 : ((CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (CompletelyRegularSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (CompletelyRegularSpace (ℕ × WithTopology Bool ⊤)))
  have h79 : CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := propLogic3 (CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (CompletelyRegularSpace (ℕ × WithTopology Bool ⊤)) h88 (fact34 branchAxiom1) (fact37 branchAxiom1)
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
  have h90 : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := propLogic0 (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h91 (fact39 branchAxiom1)
  exact h90
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) := by
  have h95 : (IndiscreteTopology (WithTopology Bool ⊤)) → (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤))
  have h94 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) := propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) h95 (fact0 branchAxiom1)
  exact h94
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (WithTopology Bool ⊤) := by
  have h96 : (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) → (NormalSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.ultraconnected-implies-normal» (X := X) : NormalSpace (WithTopology Bool ⊤))
  have h93 : NormalSpace (WithTopology Bool ⊤) := propLogic1 (NormalSpace (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) h96 (fact41 branchAxiom1)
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
  have h92 : NormalSpace (ℕ × WithTopology Bool ⊤) := propLogic40 (DiscreteTopology ℕ) (NormalSpace (WithTopology Bool ⊤)) (NormalSpace (ℕ × WithTopology Bool ⊤)) h99 (fact25 branchAxiom1) (fact42 branchAxiom1)
  exact h92
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := by
  have h100 : ((NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (NormalSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-normal» (X := X) (Y := Y) : (NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (NormalSpace (ℕ × WithTopology Bool ⊤)))
  have h89 : NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := propLogic3 (NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (NormalSpace (ℕ × WithTopology Bool ⊤)) h100 (fact40 branchAxiom1) (fact43 branchAxiom1)
  exact h89
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace (WithTopology Bool ⊤) := by
  have h105 : (IndiscreteTopology (WithTopology Bool ⊤)) → (PerfectlyNormalSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-perfectly-normal» (X := X) : PerfectlyNormalSpace (WithTopology Bool ⊤))
  have h104 : PerfectlyNormalSpace (WithTopology Bool ⊤) := propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (PerfectlyNormalSpace (WithTopology Bool ⊤)) h105 (fact0 branchAxiom1)
  exact h104
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (WithTopology Bool ⊤) := by
  have h106 : (PerfectlyNormalSpace (WithTopology Bool ⊤)) → (CompletelyNormalSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : PerfectlyNormalSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace (WithTopology Bool ⊤))
  have h103 : CompletelyNormalSpace (WithTopology Bool ⊤) := propLogic1 (CompletelyNormalSpace (WithTopology Bool ⊤)) (PerfectlyNormalSpace (WithTopology Bool ⊤)) h106 (fact45 branchAxiom1)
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
  have h102 : CompletelyNormalSpace (ℕ × WithTopology Bool ⊤) := propLogic42 (CompletelyNormalSpace (WithTopology Bool ⊤)) (CompletelyNormalSpace (ℕ × WithTopology Bool ⊤)) (DiscreteTopology ℕ) h109 (fact25 branchAxiom1) (fact46 branchAxiom1)
  exact h102
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := by
  have h110 : ((CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (CompletelyNormalSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-completely-normal» (X := X) (Y := Y) : (CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (CompletelyNormalSpace (ℕ × WithTopology Bool ⊤)))
  have h101 : CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := propLogic3 (CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (CompletelyNormalSpace (ℕ × WithTopology Bool ⊤)) h110 (fact39 branchAxiom1) (fact47 branchAxiom1)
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
  have h113 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic7 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h114 (fact49 branchAxiom1)
  exact h113
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h115 : (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h112 : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic7 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h115 (fact50 branchAxiom1)
  exact h112
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h116 : ((PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (PerfectlyNormalSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-perfectly-normal» (X := X) (Y := Y) : (PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (PerfectlyNormalSpace (ℕ × WithTopology Bool ⊤)))
  have h111 : ¬(PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic8 (PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (ℕ × WithTopology Bool ⊤)) h116 (fact51 branchAxiom1)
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
  have h117 : ¬(PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic9 (PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) h124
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
  have h125 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic9 (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) h132
  exact h125
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h134 : (TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := (TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)
    intro h1
    let : TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))
  have h133 : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic10 (TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) h134 (fact54 branchAxiom1)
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
  have h136 : ¬(LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic11 (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h137 (fact33 branchAxiom1) (fact51 branchAxiom1)
  exact h136
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h138 : ((LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (LocallyConnectedSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-locally-connected» (X := X) (Y := Y) : (LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (LocallyConnectedSpace (ℕ × WithTopology Bool ⊤)))
  have h135 : ¬(LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic8 (LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (LocallyConnectedSpace (ℕ × WithTopology Bool ⊤)) h138 (fact56 branchAxiom1)
  exact h135
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h141 : (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h140 : ¬(LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic7 (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h141 (fact56 branchAxiom1)
  exact h140
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h142 : ((LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (LocallyPathConnectedSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-locally-path-connected» (X := X) (Y := Y) : (LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (LocallyPathConnectedSpace (ℕ × WithTopology Bool ⊤)))
  have h139 : ¬(LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic8 (LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (LocallyPathConnectedSpace (ℕ × WithTopology Bool ⊤)) h142 (fact58 branchAxiom1)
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
  have h146 : ¬(TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic7 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h147 (fact50 branchAxiom1)
  exact h146
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h148 : (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-fully-t4» (X := X) : TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h145 : ¬(DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic10 (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) h148 (fact61 branchAxiom1)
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
  have h144 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic12 (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h149 (fact60 branchAxiom1) (fact62 branchAxiom1)
  exact h144
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h150 : ((TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-locally-arc-connected» (X := X) (Y := Y) : (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤)))
  have h143 : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic8 (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤)) h150 (fact63 branchAxiom1)
  exact h143
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h152 : (TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → (PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := (TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)
    intro h1
    let : TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := h1
    exact («conditional_rule.biconnected-implies-connected» (X := X) : PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))
  have h151 : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic10 (TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) h152 (fact53 branchAxiom1)
  exact h151
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h154 : (TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) → (TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := (TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)
    intro h1
    let : TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))
  have h153 : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic7 (TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) h154 (fact65 branchAxiom1)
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
  have h155 : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic9 (TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) h162
  exact h155
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (WithTopology Bool ⊤) := by
  have h167 : (IndiscreteTopology (WithTopology Bool ⊤)) → (LocallyPathConnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (WithTopology Bool ⊤))
  have h166 : LocallyPathConnectedSpace (WithTopology Bool ⊤) := propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (LocallyPathConnectedSpace (WithTopology Bool ⊤)) h167 (fact0 branchAxiom1)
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
  have h168 : ¬(DiscreteTopology (WithTopology Bool ⊤)) := propLogic63 (DiscreteTopology (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) h169 (fact0 branchAxiom1) (fact1 branchAxiom1)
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
  have h165 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) := propLogic35 (DiscreteTopology (WithTopology Bool ⊤)) (LocallyPathConnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) h170 (fact68 branchAxiom1) (fact69 branchAxiom1)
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
  have h164 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) := propLogic59 (TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.TotallyPathDisconnectedSpace ℕ) (TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) h175 (fact70 branchAxiom1)
  exact h164
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h176 : ((TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-totally-path-disconnected» (X := X) (Y := Y) : (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)))
  have h163 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic15 (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) h176 (fact71 branchAxiom1)
  exact h163
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (WithTopology Bool ⊤) := by
  have h181 : (IndiscreteTopology (WithTopology Bool ⊤)) → (PreconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-connected» (X := X) : PreconnectedSpace (WithTopology Bool ⊤))
  have h180 : PreconnectedSpace (WithTopology Bool ⊤) := propLogic1 (PreconnectedSpace (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) h181 (fact0 branchAxiom1)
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
  have h179 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) := propLogic17 (PreconnectedSpace (WithTopology Bool ⊤)) (DiscreteTopology (WithTopology Bool ⊤)) (TotallyDisconnectedSpace (WithTopology Bool ⊤)) h182 (fact73 branchAxiom1) (fact69 branchAxiom1)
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
  have h178 : ¬(TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤)) := propLogic59 (TotallyDisconnectedSpace (WithTopology Bool ⊤)) (TotallyDisconnectedSpace ℕ) (TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤)) h187 (fact74 branchAxiom1)
  exact h178
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h188 : ((TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-totally-disconnected» (X := X) (Y := Y) : (TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤)))
  have h177 : ¬(TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic15 (TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤)) h188 (fact75 branchAxiom1)
  exact h177
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) := by
  have h192 : (TotallySeparatedSpace (WithTopology Bool ⊤)) → (T2Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TotallySeparatedSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space (WithTopology Bool ⊤))
  have h191 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) := propLogic7 (T2Space (WithTopology Bool ⊤)) (TotallySeparatedSpace (WithTopology Bool ⊤)) h192 (fact11 branchAxiom1)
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
  have h190 : ¬(TotallySeparatedSpace (ℕ × WithTopology Bool ⊤)) := propLogic59 (TotallySeparatedSpace (WithTopology Bool ⊤)) (TotallySeparatedSpace ℕ) (TotallySeparatedSpace (ℕ × WithTopology Bool ⊤)) h197 (fact77 branchAxiom1)
  exact h190
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h198 : ((TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TotallySeparatedSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TotallySeparatedSpace (ℕ × WithTopology Bool ⊤)))
  have h189 : ¬(TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic15 (TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallySeparatedSpace (ℕ × WithTopology Bool ⊤)) h198 (fact78 branchAxiom1)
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
  have h200 : ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤) := propLogic5 (ZeroDimensionalSpace (WithTopology Bool ⊤)) (ZeroDimensionalSpace ℕ) (ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤)) h201 (fact35 branchAxiom1) (fact28 branchAxiom1)
  exact h200
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := by
  have h202 : ((ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-zero-dimensional» (X := X) (Y := Y) : (ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤)))
  have h199 : ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)) := propLogic3 (ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤)) h202 (fact33 branchAxiom1) (fact80 branchAxiom1)
  exact h199
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) := by
  have h206 : (TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.ScatteredSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space (WithTopology Bool ⊤))
  have h205 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) := propLogic10 (TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) h206 (fact2 branchAxiom1)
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
  have h204 : ¬(TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤)) := propLogic59 (TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) (TopologyByExample.ScatteredSpace ℕ) (TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤)) h211 (fact82 branchAxiom1)
  exact h204
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h212 : ((TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-scattered» (X := X) (Y := Y) : (TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤)))
  have h203 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic15 (TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤)) h212 (fact83 branchAxiom1)
  exact h203
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h214 : ((DiscreteTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (DiscreteTopology (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (DiscreteTopology (ℕ × WithTopology Bool ⊤)))
  have h213 : ¬(DiscreteTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic8 (DiscreteTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (DiscreteTopology (ℕ × WithTopology Bool ⊤)) h214 (fact62 branchAxiom1)
  exact h213
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h217 : (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h216 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic10 (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h217 (fact51 branchAxiom1)
  exact h216
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h218 : ((TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace (ℕ × WithTopology Bool ⊤)))
  have h215 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic8 (TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (ℕ × WithTopology Bool ⊤)) h218 (fact86 branchAxiom1)
  exact h215
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
  have h221 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h220 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := propLogic10 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) h221 (fact86 branchAxiom1)
  exact h220
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h222 : ((TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-completely-metrizable» (X := X) (Y := Y) : (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × WithTopology Bool ⊤)))
  have h219 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic8 (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × WithTopology Bool ⊤)) h222 (fact88 branchAxiom1)
  exact h219
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := by
  have h224 : ((TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.CountablyMetacompactSpace (ℕ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    let Y : Type _ := ℕ × WithTopology Bool ⊤
    exact («conditional_rule.sum-countably-metacompact» (X := X) (Y := Y) : (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ↔ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) ∧ (TopologyByExample.CountablyMetacompactSpace (ℕ × WithTopology Bool ⊤)))
  have h223 : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) := propLogic8 (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.CountablyMetacompactSpace (ℕ × WithTopology Bool ⊤)) h224 (fact49 branchAxiom1)
  exact h223
end conditionalProof6
open conditionalProof6 in
theorem conditionalWitness6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (¬(T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ∧ (CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ∧ (NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ∧ (CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(DiscreteTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℕ × WithTopology Bool ⊤)))) :=
  ⟨(fact4 branchAxiom1), (fact7 branchAxiom1), (fact13 branchAxiom1), (fact16 branchAxiom1), (fact21 branchAxiom1), (fact32 branchAxiom1), (fact38 branchAxiom1), (fact44 branchAxiom1), (fact48 branchAxiom1), (fact52 branchAxiom1), (fact53 branchAxiom1), (fact54 branchAxiom1), (fact55 branchAxiom1), (fact57 branchAxiom1), (fact59 branchAxiom1), (fact64 branchAxiom1), (fact65 branchAxiom1), (fact66 branchAxiom1), (fact67 branchAxiom1), (fact72 branchAxiom1), (fact76 branchAxiom1), (fact79 branchAxiom1), (fact81 branchAxiom1), (fact84 branchAxiom1), (fact85 branchAxiom1), (fact87 branchAxiom1), (fact89 branchAxiom1), (fact90 branchAxiom1)⟩

namespace conditionalProof12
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
  have h2 : T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic1 (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h3 (fact0 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h4 : (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h1 : T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic1 (T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h4 (fact1 branchAxiom1)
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
  have h10 : CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic1 (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h11 (fact3 branchAxiom1)
  exact h10
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h12 : (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h9 : NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic0 (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h12 (fact4 branchAxiom1)
  exact h9
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h14 : (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-r0» (X := X) : R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h13 : R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic0 (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h14 (fact3 branchAxiom1)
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
  have h8 : CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic4 (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h15 (fact5 branchAxiom1) (fact6 branchAxiom1)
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
  have h7 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic6 (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h16 (fact7 branchAxiom1) (fact2 branchAxiom1)
  exact h7
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h17 : (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h6 : T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic0 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h17 (fact8 branchAxiom1)
  exact h6
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h18 : (T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h5 : T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic1 (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h18 (fact9 branchAxiom1)
  exact h5
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h20 : (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (RegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h19 : RegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic0 (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (RegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h20 (fact7 branchAxiom1)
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
  have h22 : ¬(Subsingleton (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic7 (TopologyByExample.BiconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Subsingleton (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h23 (fact13 branchAxiom1)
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
  have h21 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic24 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Subsingleton (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h24 (fact0 branchAxiom1) (fact14 branchAxiom1)
  exact h21
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h26 : (TopologyByExample.ArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : TopologyByExample.ArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h25 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic10 (TopologyByExample.ArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h26 (fact15 branchAxiom1)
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
  have h27 : ¬(LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic7 (LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h28 (fact17 branchAxiom1)
  exact h27
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h30 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h29 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic10 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h30 (fact18 branchAxiom1)
  exact h29
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h32 : (TopologyByExample.HasDispersionPoint (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.BiconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h31 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic7 (TopologyByExample.BiconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.HasDispersionPoint (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h32 (fact13 branchAxiom1)
  exact h31
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h35 : (TopologyByExample.UltraconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : TopologyByExample.UltraconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h34 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic7 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.UltraconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h35 (fact15 branchAxiom1)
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
  have h33 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic25 (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.UltraconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h36 (fact5 branchAxiom1) (fact21 branchAxiom1)
  exact h33
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h39 : (DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h38 : ¬(DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic10 (DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h39 (fact17 branchAxiom1)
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
  have h37 : ¬(TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic17 (PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h40 (fact12 branchAxiom1) (fact23 branchAxiom1)
  exact h37
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h42 : (TotallySeparatedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h41 : ¬(TotallySeparatedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic7 (TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h42 (fact24 branchAxiom1)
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
  have h45 : ¬(SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic10 (SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h46 (fact26 branchAxiom1)
  exact h45
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h47 : (IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.indiscrete-implies-second-countable» (X := X) : SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h44 : ¬(IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic10 (IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h47 (fact27 branchAxiom1)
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
  have h43 : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic17 (PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h48 (fact12 branchAxiom1) (fact28 branchAxiom1)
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
  have h49 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic63 (TopologyByExample.ScatteredSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h50 (fact1 branchAxiom1) (fact24 branchAxiom1)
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
  have h53 : CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic0 (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h54 (fact31 branchAxiom1)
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
  have h52 : ¬(TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic17 (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h55 (fact32 branchAxiom1) (fact27 branchAxiom1)
  exact h52
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h56 : (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := X) : TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h51 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic10 (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h56 (fact33 branchAxiom1)
  exact h51
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
  have h58 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h57 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := propLogic10 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h58 (fact34 branchAxiom1)
  exact h57
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h61 : (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h60 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic1 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h61 (fact3 branchAxiom1)
  exact h60
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h62 : (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1
    intro h1
    let : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h1
    exact («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))
  have h59 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := propLogic1 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) h62 (fact36 branchAxiom1)
  exact h59
end conditionalProof12
open conditionalProof12 in
theorem conditionalWitness12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (RegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  ⟨(fact2 branchAxiom1), (fact1 branchAxiom1), (fact10 branchAxiom1), (fact9 branchAxiom1), (fact8 branchAxiom1), (fact11 branchAxiom1), (fact7 branchAxiom1), (fact5 branchAxiom1), (fact4 branchAxiom1), (fact3 branchAxiom1), (fact12 branchAxiom1), (fact15 branchAxiom1), (fact16 branchAxiom1), (fact17 branchAxiom1), (fact18 branchAxiom1), (fact19 branchAxiom1), (fact13 branchAxiom1), (fact20 branchAxiom1), (fact22 branchAxiom1), (fact0 branchAxiom1), (fact24 branchAxiom1), (fact25 branchAxiom1), (fact29 branchAxiom1), (fact30 branchAxiom1), (fact23 branchAxiom1), (fact34 branchAxiom1), (fact35 branchAxiom1), (fact37 branchAxiom1)⟩

namespace conditionalProof15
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
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h7 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-not-t0» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → False))
  have h1 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic37 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h7 (fact2 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h9 : (T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)
    intro h1
    let : T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))
  have h8 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic7 (T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) (T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h9 (fact3 branchAxiom1)
  exact h8
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h13 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h12 : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h13 (fact5 branchAxiom1)
  exact h12
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h14 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))))
  have h11 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic40 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h14 (fact2 branchAxiom1) (fact6 branchAxiom1)
  exact h11
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h16 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → False))
  have h15 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic37 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h16 (fact2 branchAxiom1)
  exact h15
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h17 : (T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)
    intro h1 h2
    let : T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := h2
    exact («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))
  have h10 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic35 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) (T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h17 (fact7 branchAxiom1) (fact8 branchAxiom1)
  exact h10
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h19 : (T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)
    intro h1
    let : T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))
  have h18 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic7 (T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) (T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h19 (fact9 branchAxiom1)
  exact h18
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h21 : (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))
  have h20 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic10 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) (T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h21 (fact10 branchAxiom1)
  exact h20
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by exact TopologyByExample.GoodManifold.normalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h26 : (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.t1-implies-r0» (X := X) : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h25 : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h26 (fact1 branchAxiom1)
  exact h25
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h27 : (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.normal-r0-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h24 : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic4 (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h27 (fact12 branchAxiom1) (fact13 branchAxiom1)
  exact h24
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h28 : (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h23 : RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h28 (fact14 branchAxiom1)
  exact h23
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h29 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-regular» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))))
  have h22 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic40 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h29 (fact2 branchAxiom1) (fact15 branchAxiom1)
  exact h22
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h31 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))))
  have h30 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic42 (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h31 (fact2 branchAxiom1) (fact14 branchAxiom1)
  exact h30
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h33 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-normal» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))))
  have h32 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic40 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h33 (fact2 branchAxiom1) (fact12 branchAxiom1)
  exact h32
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by exact TopologyByExample.GoodManifold.not_completelyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h35 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))))
  have h34 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic69 (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h35 (fact2 branchAxiom1) (fact19 branchAxiom1)
  exact h34
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h38 : (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h37 : ¬(PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic7 (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h38 (fact19 branchAxiom1)
  exact h37
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h39 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))))
  have h36 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic47 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h39 (fact2 branchAxiom1) (fact21 branchAxiom1)
  exact h36
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h43 : (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h42 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h43 (fact23 branchAxiom1)
  exact h42
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h44 : (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h41 : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h44 (fact24 branchAxiom1)
  exact h41
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h45 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))))
  have h40 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic42 (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h45 (fact2 branchAxiom1) (fact25 branchAxiom1)
  exact h40
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h47 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-path-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))))
  have h46 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic40 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h47 (fact2 branchAxiom1) (fact24 branchAxiom1)
  exact h46
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h49 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))))
  have h48 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic42 (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h49 (fact2 branchAxiom1) (fact23 branchAxiom1)
  exact h48
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h52 : (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h51 : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h52 (fact6 branchAxiom1)
  exact h51
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h53 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))))
  have h50 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic40 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h53 (fact2 branchAxiom1) (fact29 branchAxiom1)
  exact h50
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h55 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → False))
  have h54 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic48 (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h55 (fact2 branchAxiom1)
  exact h54
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h57 : (TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))
  have h56 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic7 (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) (TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h57 (fact31 branchAxiom1)
  exact h56
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h59 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → False))
  have h58 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic37 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h59 (fact2 branchAxiom1)
  exact h58
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h61 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → False))
  have h60 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic37 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h61 (fact2 branchAxiom1)
  exact h60
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h63 : (TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)
    intro h1
    let : TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := h1
    exact («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))
  have h62 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic10 (TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h63 (fact34 branchAxiom1)
  exact h62
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h65 : (TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))
  have h64 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic7 (T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) (TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h65 (fact9 branchAxiom1)
  exact h64
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h67 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → False))
  have h66 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic37 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h67 (fact2 branchAxiom1)
  exact h66
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h69 : (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)
    intro h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))
  have h68 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic10 (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) (T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h69 (fact3 branchAxiom1)
  exact h68
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h71 : (DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)
    intro h1
    let : DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := h1
    exact («conditional_rule.discrete-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))
  have h70 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic10 (DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h71 (fact37 branchAxiom1)
  exact h70
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h73 : (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))
  have h72 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic10 (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h73 (fact22 branchAxiom1)
  exact h72
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h75 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))
  have h74 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic10 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) h75 (fact40 branchAxiom1)
  exact h74
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by exact TopologyByExample.GoodManifold.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := by
  have h77 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1))))
  have h76 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) := propLogic69 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h77 (fact2 branchAxiom1) (fact42 branchAxiom1)
  exact h76
end conditionalProof15
open conditionalProof15 in
theorem conditionalWitness15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : (¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ (¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ (¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ (¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ (¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.GoodManifold.Space branchAxiom1)))) :=
  ⟨(fact3 branchAxiom1), (fact4 branchAxiom1), (fact9 branchAxiom1), (fact10 branchAxiom1), (fact11 branchAxiom1), (fact16 branchAxiom1), (fact17 branchAxiom1), (fact18 branchAxiom1), (fact20 branchAxiom1), (fact22 branchAxiom1), (fact26 branchAxiom1), (fact27 branchAxiom1), (fact28 branchAxiom1), (fact30 branchAxiom1), (fact7 branchAxiom1), (fact8 branchAxiom1), (fact31 branchAxiom1), (fact32 branchAxiom1), (fact33 branchAxiom1), (fact34 branchAxiom1), (fact35 branchAxiom1), (fact36 branchAxiom1), (fact37 branchAxiom1), (fact38 branchAxiom1), (fact39 branchAxiom1), (fact40 branchAxiom1), (fact41 branchAxiom1), (fact43 branchAxiom1)⟩

namespace conditionalProof28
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
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)) := by
  have h9 : (((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
    clear * -
    let X : Type _ := TopologyByExample.DoubledDiscreteReals.Space
    exact («conditional_rule.open-extension-has-closed-point» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))
  have h8 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)) := propLogic36 (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h9
  exact h8
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
  have h10 : (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)
    intro h1
    let : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)) := h1
    exact («conditional_rule.closed-extension-has-closed-point» (X := X) : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h7 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := propLogic1 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h10 (fact3 branchAxiom1)
  exact h7
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : IndiscreteTopology (WithTopology Bool ⊤) := by
  have h15 : IndiscreteTopology (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
  exact h15
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(Subsingleton (WithTopology Bool ⊤)) := by
  have h17 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h17
  have h16 : ¬(Subsingleton (WithTopology Bool ⊤)) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h17
    exact (not_subsingleton X))
  exact h16
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T0Space (WithTopology Bool ⊤)) := by
  have h18 : (IndiscreteTopology (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) → (Subsingleton (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    let : T0Space (WithTopology Bool ⊤) := h2
    exact («conditional_rule.indiscrete-t0-implies-subsingleton» (X := X) : Subsingleton (WithTopology Bool ⊤))
  have h14 : ¬(T0Space (WithTopology Bool ⊤)) := propLogic17 (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) h18 (fact5 branchAxiom1) (fact6 branchAxiom1)
  exact h14
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T0Space TopologyByExample.DoubledDiscreteReals.Space) := by
  have h20 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h20
  have h21 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h20
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h21
  have h19 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h20
    let h_infinite := h21
    exact (inferInstance))
  have h23 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h23
  have h22 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h23
    exact (inferInstance))
  have h24 : ((T0Space TopologyByExample.DoubledDiscreteReals.Space) ↔ (T0Space (WithDiscreteTopology ℝ)) ∧ (T0Space (WithTopology Bool ⊤))) := by
    clear * - h19 h22
    let X : Type _ := WithDiscreteTopology ℝ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty (WithDiscreteTopology ℝ) := h19
    let : Nonempty (WithTopology Bool ⊤) := h22
    exact («conditional_rule.product-t0» (X := X) (Y := Y) : (T0Space TopologyByExample.DoubledDiscreteReals.Space) ↔ (T0Space (WithDiscreteTopology ℝ)) ∧ (T0Space (WithTopology Bool ⊤)))
  have h13 : ¬(T0Space TopologyByExample.DoubledDiscreteReals.Space) := propLogic15 (T0Space TopologyByExample.DoubledDiscreteReals.Space) (T0Space (WithDiscreteTopology ℝ)) (T0Space (WithTopology Bool ⊤)) h24 (fact7 branchAxiom1)
  exact h13
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T0Space (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
  have h25 : ((T0Space (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) ↔ (T0Space TopologyByExample.DoubledDiscreteReals.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.DoubledDiscreteReals.Space
    exact («conditional_rule.open-extension-t0» (X := X) : (T0Space (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) ↔ (T0Space TopologyByExample.DoubledDiscreteReals.Space))
  have h12 : ¬(T0Space (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := propLogic56 (T0Space TopologyByExample.DoubledDiscreteReals.Space) (T0Space (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h25 (fact8 branchAxiom1)
  exact h12
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T0Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h26 : ((T0Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) ↔ (T0Space (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) ↔ (T0Space (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h11 : ¬(T0Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic60 (T0Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (T0Space (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h26 (fact9 branchAxiom1)
  exact h11
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h27 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (T0Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-t0» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (T0Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h1 : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic70 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (T0Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h27 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact10 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h30 : (T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T0Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1
    let : T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h29 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic7 (T0Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h30 (fact10 branchAxiom1)
  exact h29
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h31 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-t1» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h28 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic70 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h31 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact12 branchAxiom1)
  exact h28
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
  have h35 : (((TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h34 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := propLogic36 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h35
  exact h34
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
  have h40 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h40
  have h41 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h40
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h41
  have h39 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h40
    let h_infinite := h41
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h39
  have h43 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h43
  have h42 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h43
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h42
  have h38 : Nonempty TopologyByExample.DoubledDiscreteReals.Space := inferInstance
  have h44 : (((TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) → False)) := by
    clear * - h38
    let X : Type _ := TopologyByExample.DoubledDiscreteReals.Space
    let : Nonempty TopologyByExample.DoubledDiscreteReals.Space := h38
    exact («conditional_rule.open-extension-not-totally-path-disconnected» (X := X) : ((TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) → False))
  have h37 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := propLogic9 (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h44
  exact h37
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h45 : (((TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)
    exact («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := X) : ((TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))
  have h36 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic71 (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h45 (fact15 branchAxiom1)
  exact h36
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h46 : (T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1 h2
    let : T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h33 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic35 (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h46 (fact14 branchAxiom1) (fact16 branchAxiom1)
  exact h33
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h47 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-t2» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h32 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic70 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h47 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact17 branchAxiom1)
  exact h32
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h50 : (T25Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1
    let : T25Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h49 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic7 (T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (T25Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h50 (fact17 branchAxiom1)
  exact h49
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h51 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T25Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (T25Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-urysohn» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T25Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (T25Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h48 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic70 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (T25Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h51 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact19 branchAxiom1)
  exact h48
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
  have h56 : (((PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)
    exact («conditional_rule.closed-extension-hyperconnected» (X := X) : ((PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h55 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := propLogic36 (PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h56
  exact h55
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
  have h57 : (PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1
    let : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h54 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := propLogic0 (PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h57 (fact21 branchAxiom1)
  exact h54
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)) := by
  have h61 : (((PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
    clear * -
    let X : Type _ := TopologyByExample.DoubledDiscreteReals.Space
    exact («conditional_rule.open-extension-connected» (X := X) : ((PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))
  have h60 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)) := propLogic36 (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h61
  exact h60
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : DiscreteTopology (WithDiscreteTopology ℝ) := by
  have h69 : DiscreteTopology (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h69
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(Countable (WithDiscreteTopology ℝ)) := by
  have h71 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h71
  have h70 : ¬(Countable (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h71
    exact (not_countable))
  exact h70
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h72 : (∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (DiscreteTopology (WithDiscreteTopology ℝ)) → (Countable (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h2
    exact («conditional_rule.countable-chain-condition-discrete-implies-countable» (X := X) (h1 := h1) : Countable (WithDiscreteTopology ℝ))
  have h68 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic12 (Countable (WithDiscreteTopology ℝ)) (∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (DiscreteTopology (WithDiscreteTopology ℝ)) h72 (fact24 branchAxiom1) (fact25 branchAxiom1)
  exact h68
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) := by
  have h73 : (TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) → (∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.separable-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h67 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) := propLogic7 (∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) h73 (fact26 branchAxiom1)
  exact h67
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) := by
  have h74 : (SecondCountableTopology (WithDiscreteTopology ℝ)) → (TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : SecondCountableTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.second-countable-implies-separable» (X := X) : TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ))
  have h66 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) := propLogic10 (SecondCountableTopology (WithDiscreteTopology ℝ)) (TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) h74 (fact27 branchAxiom1)
  exact h66
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(SecondCountableTopology TopologyByExample.DoubledDiscreteReals.Space) := by
  have h76 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h76
  have h75 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h76
    exact (inferInstance))
  have h77 : (((SecondCountableTopology TopologyByExample.DoubledDiscreteReals.Space) → (SecondCountableTopology (WithDiscreteTopology ℝ)))) := by
    clear * - h75
    let X : Type _ := WithDiscreteTopology ℝ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty (WithTopology Bool ⊤) := h75
    exact («conditional_rule.product-second-countable-first-factor» (X := X) (Y := Y) : ((SecondCountableTopology TopologyByExample.DoubledDiscreteReals.Space) → (SecondCountableTopology (WithDiscreteTopology ℝ))))
  have h65 : ¬(SecondCountableTopology TopologyByExample.DoubledDiscreteReals.Space) := propLogic71 (SecondCountableTopology TopologyByExample.DoubledDiscreteReals.Space) (SecondCountableTopology (WithDiscreteTopology ℝ)) h77 (fact28 branchAxiom1)
  exact h65
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
  have h78 : ((SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) ↔ (SecondCountableTopology TopologyByExample.DoubledDiscreteReals.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.DoubledDiscreteReals.Space
    exact («conditional_rule.open-extension-second-countable» (X := X) : (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) ↔ (SecondCountableTopology TopologyByExample.DoubledDiscreteReals.Space))
  have h64 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := propLogic56 (SecondCountableTopology TopologyByExample.DoubledDiscreteReals.Space) (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h78 (fact29 branchAxiom1)
  exact h64
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
  have h79 : (Finite (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) → (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)
    intro h1
    let : Finite (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)) := h1
    exact («conditional_rule.finite-implies-second-countable» (X := X) : SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))
  have h63 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := propLogic10 (Finite (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h79 (fact30 branchAxiom1)
  exact h63
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
  have h80 : (TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) → (¬(T0Space (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (Finite (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)
    intro h1 h2
    let : TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)) := h1
    exact («conditional_rule.biconnected-not-t0-implies-finite» (X := X) (h2 := h2) : Finite (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))
  have h62 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := propLogic72 (TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) (Finite (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) (T0Space (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h80 (fact9 branchAxiom1) (fact31 branchAxiom1)
  exact h62
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h81 : (((PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)
    exact («conditional_rule.closed-extension-biconnected-reflection» (X := X) : ((PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))
  have h59 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic64 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h81 (fact23 branchAxiom1) (fact32 branchAxiom1)
  exact h59
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(Subsingleton (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h82 : (Subsingleton (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1
    let : Subsingleton (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h58 : ¬(Subsingleton (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic7 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (Subsingleton (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h82 (fact33 branchAxiom1)
  exact h58
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h83 : (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (Subsingleton (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h53 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic16 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (Subsingleton (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h83 (fact22 branchAxiom1) (fact34 branchAxiom1)
  exact h53
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h84 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-functionally-hausdorff» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h52 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic73 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h84 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact35 branchAxiom1)
  exact h52
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h89 : ((SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) ↔ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)
    exact («conditional_rule.closed-extension-second-countable» (X := X) : (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) ↔ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h88 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic60 (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h89 (fact30 branchAxiom1)
  exact h88
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(IndiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h90 : (IndiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1
    let : IndiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    exact («conditional_rule.indiscrete-implies-second-countable» (X := X) : SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h87 : ¬(IndiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic10 (IndiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h90 (fact37 branchAxiom1)
  exact h87
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h91 : (PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (IndiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1 h2
    let : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    let : RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h2
    exact («conditional_rule.hyperconnected-regular-implies-indiscrete» (X := X) : IndiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h86 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic17 (PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (IndiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h91 (fact21 branchAxiom1) (fact38 branchAxiom1)
  exact h86
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h92 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h85 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic70 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h92 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact39 branchAxiom1)
  exact h85
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h95 : (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (IndiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    let : CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h2
    exact («conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := X) : IndiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h94 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic24 (CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (IndiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h95 (fact22 branchAxiom1) (fact38 branchAxiom1)
  exact h94
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h96 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-completely-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h93 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic73 (CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h96 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact41 branchAxiom1)
  exact h93
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by exact TopologyByExample.GoodManifold.normalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)) := by
  have h101 : (((TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
    clear * -
    let X : Type _ := TopologyByExample.DoubledDiscreteReals.Space
    exact («conditional_rule.open-extension-ultraconnected» (X := X) : ((TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))
  have h100 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)) := propLogic36 (TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h101
  exact h100
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
  have h102 : ((TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) ↔ (TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)
    exact («conditional_rule.closed-extension-ultraconnected» (X := X) : (TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) ↔ (TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h99 : TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := propLogic28 (TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h102 (fact44 branchAxiom1)
  exact h99
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
  have h103 : (TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1
    let : TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    exact («conditional_rule.ultraconnected-implies-normal» (X := X) : NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h98 : NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := propLogic1 (NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h103 (fact45 branchAxiom1)
  exact h98
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h104 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h97 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic74 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h104 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact43 branchAxiom1) (fact46 branchAxiom1)
  exact h97
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PreirreducibleSpace (WithDiscreteTopology ℝ)) := by
  have h112 : (PreirreducibleSpace (WithDiscreteTopology ℝ)) → (∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : PreirreducibleSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h111 : ¬(PreirreducibleSpace (WithDiscreteTopology ℝ)) := propLogic7 (∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace (WithDiscreteTopology ℝ)) h112 (fact26 branchAxiom1)
  exact h111
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PreirreducibleSpace TopologyByExample.DoubledDiscreteReals.Space) := by
  have h114 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h114
  have h115 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h114
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h115
  have h113 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h114
    let h_infinite := h115
    exact (inferInstance))
  have h117 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h117
  have h116 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h117
    exact (inferInstance))
  have h118 : ((PreirreducibleSpace TopologyByExample.DoubledDiscreteReals.Space) ↔ (PreirreducibleSpace (WithDiscreteTopology ℝ)) ∧ (PreirreducibleSpace (WithTopology Bool ⊤))) := by
    clear * - h113 h116
    let X : Type _ := WithDiscreteTopology ℝ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty (WithDiscreteTopology ℝ) := h113
    let : Nonempty (WithTopology Bool ⊤) := h116
    exact («conditional_rule.product-hyperconnected» (X := X) (Y := Y) : (PreirreducibleSpace TopologyByExample.DoubledDiscreteReals.Space) ↔ (PreirreducibleSpace (WithDiscreteTopology ℝ)) ∧ (PreirreducibleSpace (WithTopology Bool ⊤)))
  have h110 : ¬(PreirreducibleSpace TopologyByExample.DoubledDiscreteReals.Space) := propLogic8 (PreirreducibleSpace TopologyByExample.DoubledDiscreteReals.Space) (PreirreducibleSpace (WithDiscreteTopology ℝ)) (PreirreducibleSpace (WithTopology Bool ⊤)) h118 (fact48 branchAxiom1)
  exact h110
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.DoubledDiscreteReals.Space) := by
  have h119 : (TopologyByExample.HereditarilyConnectedSpace TopologyByExample.DoubledDiscreteReals.Space) → (PreirreducibleSpace TopologyByExample.DoubledDiscreteReals.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DoubledDiscreteReals.Space
    intro h1
    let : TopologyByExample.HereditarilyConnectedSpace TopologyByExample.DoubledDiscreteReals.Space := h1
    exact («conditional_rule.hereditarily-connected-implies-hyperconnected» (X := X) : PreirreducibleSpace TopologyByExample.DoubledDiscreteReals.Space)
  have h109 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.DoubledDiscreteReals.Space) := propLogic10 (TopologyByExample.HereditarilyConnectedSpace TopologyByExample.DoubledDiscreteReals.Space) (PreirreducibleSpace TopologyByExample.DoubledDiscreteReals.Space) h119 (fact49 branchAxiom1)
  exact h109
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
  have h120 : ((TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) ↔ (TopologyByExample.HereditarilyConnectedSpace TopologyByExample.DoubledDiscreteReals.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.DoubledDiscreteReals.Space
    exact («conditional_rule.open-extension-hereditarily-connected» (X := X) : (TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) ↔ (TopologyByExample.HereditarilyConnectedSpace TopologyByExample.DoubledDiscreteReals.Space))
  have h108 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := propLogic56 (TopologyByExample.HereditarilyConnectedSpace TopologyByExample.DoubledDiscreteReals.Space) (TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h120 (fact50 branchAxiom1)
  exact h108
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h121 : ((TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) ↔ (TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)
    exact («conditional_rule.closed-extension-hereditarily-connected» (X := X) : (TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) ↔ (TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h107 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic60 (TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h121 (fact51 branchAxiom1)
  exact h107
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h122 : (PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1 h2
    let : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    let : CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h2
    exact («conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := X) : TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h106 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic24 (CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h122 (fact21 branchAxiom1) (fact52 branchAxiom1)
  exact h106
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h123 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-completely-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h105 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic73 (CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h123 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact53 branchAxiom1)
  exact h105
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h126 : (PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h125 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic7 (CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h126 (fact53 branchAxiom1)
  exact h125
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h127 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-perfectly-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h124 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic70 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h127 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact55 branchAxiom1)
  exact h124
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h131 : (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h130 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h131 (fact57 branchAxiom1)
  exact h130
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h132 : (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h129 : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h132 (fact58 branchAxiom1)
  exact h129
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
  have h134 : (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h133 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := propLogic1 (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h134 (fact14 branchAxiom1)
  exact h133
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h135 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h128 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic75 (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h135 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact59 branchAxiom1) (fact60 branchAxiom1)
  exact h128
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h137 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h136 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic74 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h137 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact58 branchAxiom1) (fact14 branchAxiom1)
  exact h136
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h139 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h138 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic73 (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h139 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact16 branchAxiom1)
  exact h138
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h143 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h142 : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h143 (fact64 branchAxiom1)
  exact h142
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h144 : (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h141 : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h144 (fact65 branchAxiom1)
  exact h141
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
  have h147 : (((LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)
    exact («conditional_rule.closed-extension-locally-path-connected» (X := X) : ((LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h146 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := propLogic36 (LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h147
  exact h146
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
  have h148 : (LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h145 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := propLogic1 (LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h148 (fact67 branchAxiom1)
  exact h145
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h149 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-locally-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h140 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic74 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h149 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact66 branchAxiom1) (fact68 branchAxiom1)
  exact h140
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h151 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-locally-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h150 : LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic74 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h151 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact65 branchAxiom1) (fact67 branchAxiom1)
  exact h150
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h154 : (((TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)
    exact («conditional_rule.closed-extension-nonconstant-path-not-locally-arc-connected» (X := X) : ((TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))
  have h153 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic71 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h154 (fact15 branchAxiom1)
  exact h153
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h155 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-locally-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h152 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic70 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h155 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact71 branchAxiom1)
  exact h152
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
  have h161 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h161
  have h162 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h161
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h162
  have h160 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h161
    let h_infinite := h162
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h160
  have h164 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h164
  have h163 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h164
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h163
  have h159 : Nonempty TopologyByExample.DoubledDiscreteReals.Space := inferInstance
  have h165 : (((TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) → False)) := by
    clear * - h159
    let X : Type _ := TopologyByExample.DoubledDiscreteReals.Space
    let : Nonempty TopologyByExample.DoubledDiscreteReals.Space := h159
    exact («conditional_rule.open-extension-not-totally-disconnected» (X := X) : ((TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) → False))
  have h158 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := propLogic9 (TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h165
  exact h158
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h166 : (((TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) → (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) ∧ ((TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)
    exact («conditional_rule.closed-extension-dispersion-point» (X := X) : ((TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) → (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) ∧ ((TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))
  have h157 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic58 (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h166 (fact73 branchAxiom1)
  exact h157
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h167 : Nontrivial (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
  have h168 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * - h167
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    let : Nontrivial (TopologyByExample.GoodManifold.Space branchAxiom1) := h167
    exact («conditional_rule.wedge-not-biconnected-right» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h156 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic76 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h168 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact59 branchAxiom1) (fact60 branchAxiom1) (fact74 branchAxiom1)
  exact h156
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h170 : (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))
  have h169 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic7 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) h170 (fact75 branchAxiom1)
  exact h169
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h175 : (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.t1-implies-r0» (X := X) : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h174 : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h175 (fact1 branchAxiom1)
  exact h174
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by exact TopologyByExample.GoodManifold.not_completelyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h178 : (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h177 : ¬(PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic7 (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h178 (fact78 branchAxiom1)
  exact h177
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h179 : (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.indiscrete-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h176 : ¬(IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h179 (fact79 branchAxiom1)
  exact h176
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h180 : (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.ultraconnected-r0-implies-indiscrete» (X := X) : IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h173 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic35 (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h180 (fact77 branchAxiom1) (fact80 branchAxiom1)
  exact h173
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h181 : (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h172 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic25 (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h181 (fact43 branchAxiom1) (fact81 branchAxiom1)
  exact h172
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h182 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-strongly-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h171 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic77 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h182 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact82 branchAxiom1)
  exact h171
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h185 : (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1
    let : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    exact («conditional_rule.totally-path-disconnected-implies-t1» (X := X) : T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h184 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic7 (T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h185 (fact12 branchAxiom1)
  exact h184
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h186 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-totally-path-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h183 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic70 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h186 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact84 branchAxiom1)
  exact h183
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h189 : (TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1
    let : TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    exact («conditional_rule.totally-disconnected-implies-t1» (X := X) : T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h188 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic7 (T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h189 (fact12 branchAxiom1)
  exact h188
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h190 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-totally-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h187 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic70 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h190 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact86 branchAxiom1)
  exact h187
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h193 : (TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h192 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic7 (T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h193 (fact17 branchAxiom1)
  exact h192
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h194 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-totally-separated» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h191 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic70 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h194 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact88 branchAxiom1)
  exact h191
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h197 : (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (IndiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    let : ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h2
    exact («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := X) : IndiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h196 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic17 (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (IndiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h197 (fact60 branchAxiom1) (fact38 branchAxiom1)
  exact h196
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h198 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-zero-dimensional» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h195 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic70 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h198 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact90 branchAxiom1)
  exact h195
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) := by
  have h204 : (TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.ScatteredSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space (WithTopology Bool ⊤))
  have h203 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) := propLogic10 (TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) h204 (fact7 branchAxiom1)
  exact h203
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubledDiscreteReals.Space) := by
  have h206 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h206
  have h207 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h206
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h207
  have h205 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h206
    let h_infinite := h207
    exact (inferInstance))
  have h209 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h209
  have h208 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h209
    exact (inferInstance))
  have h210 : ((TopologyByExample.ScatteredSpace TopologyByExample.DoubledDiscreteReals.Space) ↔ (TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.ScatteredSpace (WithTopology Bool ⊤))) := by
    clear * - h205 h208
    let X : Type _ := WithDiscreteTopology ℝ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty (WithDiscreteTopology ℝ) := h205
    let : Nonempty (WithTopology Bool ⊤) := h208
    exact («conditional_rule.product-scattered» (X := X) (Y := Y) : (TopologyByExample.ScatteredSpace TopologyByExample.DoubledDiscreteReals.Space) ↔ (TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)))
  have h202 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubledDiscreteReals.Space) := propLogic15 (TopologyByExample.ScatteredSpace TopologyByExample.DoubledDiscreteReals.Space) (TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ)) (TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) h210 (fact92 branchAxiom1)
  exact h202
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
  have h211 : ((TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.DoubledDiscreteReals.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.DoubledDiscreteReals.Space
    exact («conditional_rule.open-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.DoubledDiscreteReals.Space))
  have h201 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := propLogic56 (TopologyByExample.ScatteredSpace TopologyByExample.DoubledDiscreteReals.Space) (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h211 (fact93 branchAxiom1)
  exact h201
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h212 : ((TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h200 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic60 (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) h212 (fact94 branchAxiom1)
  exact h200
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h213 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-scattered» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h199 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic70 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h213 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact95 branchAxiom1)
  exact h199
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h216 : (DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1
    let : DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h215 : ¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic10 (DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h216 (fact95 branchAxiom1)
  exact h215
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h217 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-discrete» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h214 : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic73 (DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h217 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact97 branchAxiom1)
  exact h214
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := by
  have h221 : (((TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)
    exact («conditional_rule.closed-extension-separable» (X := X) : ((TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h220 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := propLogic36 (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h221
  exact h220
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h222 : (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    let : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h219 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic11 (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h222 (fact99 branchAxiom1) (fact37 branchAxiom1)
  exact h219
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h223 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h218 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic70 (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h223 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact100 branchAxiom1)
  exact h218
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
  have h226 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))
  have h225 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) := propLogic10 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) h226 (fact100 branchAxiom1)
  exact h225
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h227 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-completely-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h224 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic73 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h227 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact102 branchAxiom1)
  exact h224
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by exact TopologyByExample.GoodManifold.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := by
  have h229 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))
    exact («conditional_rule.wedge-countably-metacompact» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))))
  have h228 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) := propLogic78 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) h229 (fact2 branchAxiom1) (fact4 branchAxiom1) (fact104 branchAxiom1)
  exact h228
end conditionalProof28
open conditionalProof28 in
theorem conditionalWitness28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : (¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) ∧ (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space))))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.DoubledDiscreteReals.Space)))))) :=
  ⟨(fact11 branchAxiom1), (fact13 branchAxiom1), (fact18 branchAxiom1), (fact20 branchAxiom1), (fact36 branchAxiom1), (fact40 branchAxiom1), (fact42 branchAxiom1), (fact47 branchAxiom1), (fact54 branchAxiom1), (fact56 branchAxiom1), (fact61 branchAxiom1), (fact62 branchAxiom1), (fact63 branchAxiom1), (fact69 branchAxiom1), (fact70 branchAxiom1), (fact72 branchAxiom1), (fact75 branchAxiom1), (fact76 branchAxiom1), (fact83 branchAxiom1), (fact85 branchAxiom1), (fact87 branchAxiom1), (fact89 branchAxiom1), (fact91 branchAxiom1), (fact96 branchAxiom1), (fact98 branchAxiom1), (fact101 branchAxiom1), (fact103 branchAxiom1), (fact105 branchAxiom1)⟩

namespace conditionalProof38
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
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)) := by
  have h8 : (((TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    exact («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h7 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)) := propLogic36 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h8
  exact h7
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T1Space TopologyByExample.AlexandroffSquare := by
  have h12 : (T2Space TopologyByExample.AlexandroffSquare) → (T1Space TopologyByExample.AlexandroffSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    intro h1
    let : T2Space TopologyByExample.AlexandroffSquare := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.AlexandroffSquare)
  have h11 : T1Space TopologyByExample.AlexandroffSquare := propLogic1 (T1Space TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) h12 (fact4 branchAxiom1)
  exact h11
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare := by
  have h13 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have h14 : (T1Space TopologyByExample.AlexandroffSquare) → (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) := by
    clear * - h13
    let X : Type _ := TopologyByExample.AlexandroffSquare
    let : Nonempty TopologyByExample.AlexandroffSquare := h13
    intro h1
    let : T1Space TopologyByExample.AlexandroffSquare := h1
    exact («conditional_rule.t1-nonempty-implies-has-closed-point» (X := X) : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare)
  have h10 : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare := propLogic1 (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) (T1Space TopologyByExample.AlexandroffSquare) h14 (fact5 branchAxiom1)
  exact h10
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
  have h15 : (((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    exact («conditional_rule.indiscrete-tail-blowup-not-t0» (X := X) : ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → False))
  have h9 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := propLogic37 (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h15 (fact6 branchAxiom1)
  exact h9
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h16 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-t0» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h1 : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (T0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h16 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact7 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
  have h19 : (T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    intro h1
    let : T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))
  have h18 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := propLogic7 (T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h19 (fact7 branchAxiom1)
  exact h18
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h20 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-t1» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h17 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h20 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact9 branchAxiom1)
  exact h17
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare := by
  have h25 : (TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    intro h1
    let : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare)
  have h24 : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare := propLogic0 (TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare) h25 (fact11 branchAxiom1)
  exact h24
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)) := by
  have h26 : (((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    exact («conditional_rule.indiscrete-tail-blowup-path-connected» (X := X) : ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare)))
  have h23 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)) := propLogic40 (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h26 (fact6 branchAxiom1) (fact12 branchAxiom1)
  exact h23
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
  have h28 : (((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    exact («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := X) : ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → False))
  have h27 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := propLogic48 (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) h28 (fact6 branchAxiom1)
  exact h27
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
  have h29 : (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    intro h1 h2
    let : T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)) := h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)) := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))
  have h22 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := propLogic35 (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h29 (fact13 branchAxiom1) (fact14 branchAxiom1)
  exact h22
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h30 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-t2» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h21 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (T2Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h30 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact15 branchAxiom1)
  exact h21
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
  have h33 : (T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    intro h1
    let : T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)) := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))
  have h32 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := propLogic7 (T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h33 (fact15 branchAxiom1)
  exact h32
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h34 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-urysohn» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h31 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (T25Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h34 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact17 branchAxiom1)
  exact h31
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
  have h37 : (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)) := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))
  have h36 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := propLogic10 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h37 (fact17 branchAxiom1)
  exact h36
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h38 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-functionally-hausdorff» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h35 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic39 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h38 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact19 branchAxiom1)
  exact h35
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by exact TopologyByExample.GoodManifold.normalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h43 : (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.t1-implies-r0» (X := X) : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h42 : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (T1Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h43 (fact1 branchAxiom1)
  exact h42
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h44 : (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.normal-r0-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h41 : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic4 (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) h44 (fact21 branchAxiom1) (fact22 branchAxiom1)
  exact h41
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h45 : (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h40 : RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h45 (fact23 branchAxiom1)
  exact h40
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : WeaklyLocallyCompactSpace TopologyByExample.AlexandroffSquare := by
  have h49 : (CompactSpace TopologyByExample.AlexandroffSquare) → (WeaklyLocallyCompactSpace TopologyByExample.AlexandroffSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    intro h1
    let : CompactSpace TopologyByExample.AlexandroffSquare := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.AlexandroffSquare)
  have h48 : WeaklyLocallyCompactSpace TopologyByExample.AlexandroffSquare := propLogic0 (CompactSpace TopologyByExample.AlexandroffSquare) (WeaklyLocallyCompactSpace TopologyByExample.AlexandroffSquare) h49 (fact25 branchAxiom1)
  exact h48
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace TopologyByExample.AlexandroffSquare := by
  have h50 : (T2Space TopologyByExample.AlexandroffSquare) → (WeaklyLocallyCompactSpace TopologyByExample.AlexandroffSquare) → (RegularSpace TopologyByExample.AlexandroffSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    intro h1 h2
    let : T2Space TopologyByExample.AlexandroffSquare := h1
    let : WeaklyLocallyCompactSpace TopologyByExample.AlexandroffSquare := h2
    exact («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := X) : RegularSpace TopologyByExample.AlexandroffSquare)
  have h47 : RegularSpace TopologyByExample.AlexandroffSquare := propLogic4 (RegularSpace TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) (WeaklyLocallyCompactSpace TopologyByExample.AlexandroffSquare) h50 (fact4 branchAxiom1) (fact26 branchAxiom1)
  exact h47
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)) := by
  have h51 : (((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (RegularSpace TopologyByExample.AlexandroffSquare) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (RegularSpace TopologyByExample.AlexandroffSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    exact («conditional_rule.indiscrete-tail-blowup-regular» (X := X) : ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (RegularSpace TopologyByExample.AlexandroffSquare) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (RegularSpace TopologyByExample.AlexandroffSquare)))
  have h46 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)) := propLogic40 (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) (RegularSpace TopologyByExample.AlexandroffSquare) (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h51 (fact6 branchAxiom1) (fact27 branchAxiom1)
  exact h46
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
  have h52 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h39 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := propLogic41 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (RegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h52 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact24 branchAxiom1) (fact28 branchAxiom1)
  exact h39
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare := by
  have h57 : (CompactSpace TopologyByExample.AlexandroffSquare) → (T2Space TopologyByExample.AlexandroffSquare) → (TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    intro h1 h2
    let : CompactSpace TopologyByExample.AlexandroffSquare := h1
    let : T2Space TopologyByExample.AlexandroffSquare := h2
    exact («conditional_rule.compact-hausdorff-implies-realcompact» (X := X) : TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare)
  have h56 : TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare := propLogic6 (CompactSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) h57 (fact25 branchAxiom1) (fact4 branchAxiom1)
  exact h56
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace TopologyByExample.AlexandroffSquare := by
  have h58 : (TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare) → (CompletelyRegularSpace TopologyByExample.AlexandroffSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    intro h1
    let : TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare := h1
    exact («conditional_rule.realcompact-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.AlexandroffSquare)
  have h55 : CompletelyRegularSpace TopologyByExample.AlexandroffSquare := propLogic1 (CompletelyRegularSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare) h58 (fact30 branchAxiom1)
  exact h55
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)) := by
  have h59 : (((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (CompletelyRegularSpace TopologyByExample.AlexandroffSquare) → (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (CompletelyRegularSpace TopologyByExample.AlexandroffSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    exact («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := X) : ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (CompletelyRegularSpace TopologyByExample.AlexandroffSquare) → (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (CompletelyRegularSpace TopologyByExample.AlexandroffSquare)))
  have h54 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)) := propLogic42 (CompletelyRegularSpace TopologyByExample.AlexandroffSquare) (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) h59 (fact6 branchAxiom1) (fact31 branchAxiom1)
  exact h54
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
  have h60 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-completely-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h53 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := propLogic43 (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (CompletelyRegularSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h60 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact23 branchAxiom1) (fact32 branchAxiom1)
  exact h53
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace TopologyByExample.AlexandroffSquare := by
  have h64 : (CompactSpace TopologyByExample.AlexandroffSquare) → (T2Space TopologyByExample.AlexandroffSquare) → (NormalSpace TopologyByExample.AlexandroffSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    intro h1 h2
    let : CompactSpace TopologyByExample.AlexandroffSquare := h1
    let : T2Space TopologyByExample.AlexandroffSquare := h2
    exact («conditional_rule.compact-t2-implies-normal» (X := X) : NormalSpace TopologyByExample.AlexandroffSquare)
  have h63 : NormalSpace TopologyByExample.AlexandroffSquare := propLogic6 (CompactSpace TopologyByExample.AlexandroffSquare) (NormalSpace TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) h64 (fact25 branchAxiom1) (fact4 branchAxiom1)
  exact h63
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)) := by
  have h65 : (((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (NormalSpace TopologyByExample.AlexandroffSquare) → (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (NormalSpace TopologyByExample.AlexandroffSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    exact («conditional_rule.indiscrete-tail-blowup-normal» (X := X) : ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (NormalSpace TopologyByExample.AlexandroffSquare) → (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (NormalSpace TopologyByExample.AlexandroffSquare)))
  have h62 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)) := propLogic40 (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) (NormalSpace TopologyByExample.AlexandroffSquare) (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h65 (fact6 branchAxiom1) (fact34 branchAxiom1)
  exact h62
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
  have h66 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h61 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := propLogic41 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h66 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact21 branchAxiom1) (fact35 branchAxiom1)
  exact h61
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by exact TopologyByExample.GoodManifold.not_completelyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h68 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-completely-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h67 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic44 (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h68 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact37 branchAxiom1)
  exact h67
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h71 : (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h70 : ¬(PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic7 (CompletelyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h71 (fact37 branchAxiom1)
  exact h70
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h72 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-perfectly-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h69 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h72 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact39 branchAxiom1)
  exact h69
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h76 : (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h75 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h76 (fact41 branchAxiom1)
  exact h75
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h77 : (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h74 : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h77 (fact42 branchAxiom1)
  exact h74
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace TopologyByExample.AlexandroffSquare := by
  have h80 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare) → (PreconnectedSpace TopologyByExample.AlexandroffSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.AlexandroffSquare)
  have h79 : PreconnectedSpace TopologyByExample.AlexandroffSquare := propLogic1 (PreconnectedSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare) h80 (fact12 branchAxiom1)
  exact h79
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)) := by
  have h81 : (((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (PreconnectedSpace TopologyByExample.AlexandroffSquare) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PreconnectedSpace TopologyByExample.AlexandroffSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    exact («conditional_rule.indiscrete-tail-blowup-connected» (X := X) : ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (PreconnectedSpace TopologyByExample.AlexandroffSquare) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PreconnectedSpace TopologyByExample.AlexandroffSquare)))
  have h78 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)) := propLogic42 (PreconnectedSpace TopologyByExample.AlexandroffSquare) (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) h81 (fact6 branchAxiom1) (fact44 branchAxiom1)
  exact h78
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
  have h82 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h73 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := propLogic43 (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h82 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact43 branchAxiom1) (fact45 branchAxiom1)
  exact h73
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
  have h84 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h83 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := propLogic41 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h84 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact42 branchAxiom1) (fact13 branchAxiom1)
  exact h83
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h86 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h85 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic39 (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h86 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact14 branchAxiom1)
  exact h85
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
  have h89 : (((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (LocallyConnectedSpace TopologyByExample.AlexandroffSquare) → (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyConnectedSpace TopologyByExample.AlexandroffSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    exact («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := X) : ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (LocallyConnectedSpace TopologyByExample.AlexandroffSquare) → (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyConnectedSpace TopologyByExample.AlexandroffSquare)))
  have h88 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := propLogic47 (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) (LocallyConnectedSpace TopologyByExample.AlexandroffSquare) (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h89 (fact6 branchAxiom1) (fact49 branchAxiom1)
  exact h88
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h90 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-locally-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h87 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h90 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact50 branchAxiom1)
  exact h87
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) := by
  have h94 : (LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) → (LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    intro h1
    let : LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.AlexandroffSquare)
  have h93 : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) := propLogic7 (LocallyConnectedSpace TopologyByExample.AlexandroffSquare) (LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) h94 (fact49 branchAxiom1)
  exact h93
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
  have h95 : (((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    exact («conditional_rule.indiscrete-tail-blowup-locally-path-connected» (X := X) : ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare)))
  have h92 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := propLogic47 (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) (LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h95 (fact6 branchAxiom1) (fact52 branchAxiom1)
  exact h92
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h96 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-locally-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h91 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h96 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact53 branchAxiom1)
  exact h91
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
  have h99 : (((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    exact («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := X) : ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → False))
  have h98 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := propLogic37 (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h99 (fact6 branchAxiom1)
  exact h98
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h100 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-locally-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h97 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic38 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h100 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact55 branchAxiom1)
  exact h97
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
  have h104 : (((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    exact («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := X) : ((TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) → (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → False))
  have h103 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := propLogic48 (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) h104 (fact6 branchAxiom1)
  exact h103
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
  have h105 : (TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))
  have h102 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := propLogic7 (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h105 (fact57 branchAxiom1)
  exact h102
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h106 : Nontrivial (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
  have h107 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * - h106
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    let : Nontrivial (TopologyByExample.GoodManifold.Space branchAxiom1) := h106
    exact («conditional_rule.wedge-not-biconnected-right» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h101 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic49 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h107 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact43 branchAxiom1) (fact45 branchAxiom1) (fact58 branchAxiom1)
  exact h101
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h109 : (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))
  have h108 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic7 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) h109 (fact59 branchAxiom1)
  exact h108
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h114 : (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.indiscrete-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h113 : ¬(IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h114 (fact39 branchAxiom1)
  exact h113
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h115 : (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) → (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : R0Space (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.ultraconnected-r0-implies-indiscrete» (X := X) : IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h112 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic35 (IndiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (R0Space (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h115 (fact22 branchAxiom1) (fact61 branchAxiom1)
  exact h112
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h116 : (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h111 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic25 (NormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.UltraconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h116 (fact21 branchAxiom1) (fact62 branchAxiom1)
  exact h111
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h117 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-strongly-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h110 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h117 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact63 branchAxiom1)
  exact h110
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h121 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h120 : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic0 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h121 (fact65 branchAxiom1)
  exact h120
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h124 : (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h123 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h124 (fact39 branchAxiom1)
  exact h123
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h125 : (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h122 : ¬(DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h125 (fact67 branchAxiom1)
  exact h122
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h126 : (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h119 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic35 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h126 (fact66 branchAxiom1) (fact68 branchAxiom1)
  exact h119
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h127 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-totally-path-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h118 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h127 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact69 branchAxiom1)
  exact h118
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h130 : (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h129 : ¬(TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic17 (PreconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h130 (fact43 branchAxiom1) (fact68 branchAxiom1)
  exact h129
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h131 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-totally-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h128 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h131 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact71 branchAxiom1)
  exact h128
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h134 : (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h133 : ¬(TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic7 (TotallyDisconnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h134 (fact71 branchAxiom1)
  exact h133
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h135 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-totally-separated» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h132 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (TotallySeparatedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h135 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact73 branchAxiom1)
  exact h132
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := by
  have h139 : (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h138 : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := propLogic1 (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h139 (fact66 branchAxiom1)
  exact h138
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h140 : (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h137 : ¬(ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic17 (LocallyConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h140 (fact75 branchAxiom1) (fact39 branchAxiom1)
  exact h137
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h141 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-zero-dimensional» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h136 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (ZeroDimensionalSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h141 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact76 branchAxiom1)
  exact h136
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h144 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h2
    exact («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h143 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic27 (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h144 (fact65 branchAxiom1) (fact68 branchAxiom1)
  exact h143
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h145 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-scattered» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h142 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (TopologyByExample.ScatteredSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h145 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact78 branchAxiom1)
  exact h142
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h147 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-discrete» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) → (DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h146 : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic44 (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (DiscreteTopology (TopologyByExample.GoodManifold.Space branchAxiom1)) (DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h147 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact68 branchAxiom1)
  exact h146
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h149 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h148 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic45 (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h149 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact67 branchAxiom1)
  exact h148
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
  have h152 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))
  have h151 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := propLogic10 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) h152 (fact67 branchAxiom1)
  exact h151
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h153 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-completely-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h150 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic44 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h153 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact82 branchAxiom1)
  exact h150
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) := by exact TopologyByExample.GoodManifold.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := by
  have h155 : (((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) := by
    clear * -
    let X : Type _ := TopologyByExample.GoodManifold.Space branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)
    exact («conditional_rule.wedge-countably-metacompact» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))))
  have h154 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) := propLogic44 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) (TopologyByExample.HasClosedPoint (TopologyByExample.GoodManifold.Space branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))) h155 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact84 branchAxiom1)
  exact h154
end conditionalProof38
open conditionalProof38 in
theorem conditionalWitness38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : (¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) ∧ (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) ∧ (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.GoodManifold.Space branchAxiom1) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.AlexandroffSquare))))) :=
  ⟨(fact8 branchAxiom1), (fact10 branchAxiom1), (fact16 branchAxiom1), (fact18 branchAxiom1), (fact20 branchAxiom1), (fact29 branchAxiom1), (fact33 branchAxiom1), (fact36 branchAxiom1), (fact38 branchAxiom1), (fact40 branchAxiom1), (fact46 branchAxiom1), (fact47 branchAxiom1), (fact48 branchAxiom1), (fact51 branchAxiom1), (fact54 branchAxiom1), (fact56 branchAxiom1), (fact59 branchAxiom1), (fact60 branchAxiom1), (fact64 branchAxiom1), (fact70 branchAxiom1), (fact72 branchAxiom1), (fact74 branchAxiom1), (fact77 branchAxiom1), (fact79 branchAxiom1), (fact80 branchAxiom1), (fact81 branchAxiom1), (fact83 branchAxiom1), (fact85 branchAxiom1)⟩

end TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCovering01
