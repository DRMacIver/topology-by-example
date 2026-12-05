/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib
public meta import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCoveringCore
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
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.MillerAttachmentSpaces
public import TopologyByExample.Spaces.MillerBiconnectedSet
public import TopologyByExample.Spaces.MillerPowerBlowUps
public import TopologyByExample.Spaces.NyikosArcSpace
public import TopologyByExample.Spaces.NyikosBernsteinSpace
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
public import TopologyByExample.Theorems.CompleteBiconnectedMetricAmalgam
public import TopologyByExample.Theorems.CompleteBiconnectedMetricAmalgamNormalize
public import TopologyByExample.Theorems.CompleteBiconnectedMetricAmalgamPadding
public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedDisconnected
public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedPolish
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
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
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PortBouquet
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferAttachment
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealRayArcs
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
public import TopologyByExample.Theorems.RightOrderTopologies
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
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets

/-!
# Conditional witness shard 07 for `connectedness-separation-covering`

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

namespace TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCovering07
open TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCoveringCore

namespace conditionalProof4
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
  have h3 : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic1 (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h4 (fact0 branchAxiom1)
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
  have h2 : TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic1 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h6 (fact1 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
  have h7 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-not-t0» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → False))
  have h1 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := propLogic13 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) h7 (fact2 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
  have h9 : (T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)
    intro h1
    let : T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))
  have h8 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := propLogic8 (T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) h9 (fact3 branchAxiom1)
  exact h8
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h12 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))))
  have h11 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic75 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h12 (fact2 branchAxiom1) (fact5 branchAxiom1)
  exact h11
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
  have h14 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → False))
  have h13 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := propLogic13 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) h14 (fact2 branchAxiom1)
  exact h13
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
  have h15 : (T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)
    intro h1 h2
    let : T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := h2
    exact («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))
  have h10 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := propLogic42 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) h15 (fact6 branchAxiom1) (fact7 branchAxiom1)
  exact h10
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
  have h17 : (T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)
    intro h1
    let : T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))
  have h16 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := propLogic8 (T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) h17 (fact8 branchAxiom1)
  exact h16
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
  have h19 : (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))
  have h18 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := propLogic6 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) h19 (fact9 branchAxiom1)
  exact h18
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h24 : (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h23 : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic0 (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h24 (fact11 branchAxiom1)
  exact h23
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : R0Space (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h26 : (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.t1-implies-r0» (X := X) : R0Space (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h25 : R0Space (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic1 (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h26 (fact1 branchAxiom1)
  exact h25
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h27 : (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : R0Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.normal-r0-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h22 : CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic2 (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h27 (fact12 branchAxiom1) (fact13 branchAxiom1)
  exact h22
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h28 : (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h21 : RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic0 (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h28 (fact14 branchAxiom1)
  exact h21
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h29 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-regular» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1))))
  have h20 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic75 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h29 (fact2 branchAxiom1) (fact15 branchAxiom1)
  exact h20
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h31 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1))))
  have h30 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic76 (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h31 (fact2 branchAxiom1) (fact14 branchAxiom1)
  exact h30
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h33 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-normal» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))))
  have h32 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic75 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h33 (fact2 branchAxiom1) (fact12 branchAxiom1)
  exact h32
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h35 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))))
  have h34 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic76 (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h35 (fact2 branchAxiom1) (fact11 branchAxiom1)
  exact h34
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by exact TopologyByExample.NyikosArcSpace.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h39 : (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h38 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic8 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h39 (fact20 branchAxiom1)
  exact h38
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h40 : (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h37 : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h40 (fact21 branchAxiom1)
  exact h37
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
  have h41 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))))
  have h36 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := propLogic89 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h41 (fact2 branchAxiom1) (fact22 branchAxiom1)
  exact h36
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h43 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))))
  have h42 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic76 (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h43 (fact2 branchAxiom1) (fact24 branchAxiom1)
  exact h42
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h46 : (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.connected-locally-path-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h45 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic4 (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h46 (fact24 branchAxiom1) (fact5 branchAxiom1)
  exact h45
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h47 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-path-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))))
  have h44 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic75 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h47 (fact2 branchAxiom1) (fact26 branchAxiom1)
  exact h44
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h50 : (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : T2Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h49 : TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic49 (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h50 (fact0 branchAxiom1) (fact26 branchAxiom1)
  exact h49
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h51 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))))
  have h48 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic76 (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h51 (fact2 branchAxiom1) (fact28 branchAxiom1)
  exact h48
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h54 : (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h53 : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic1 (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h54 (fact5 branchAxiom1)
  exact h53
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
  have h55 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))))
  have h52 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := propLogic75 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h55 (fact2 branchAxiom1) (fact30 branchAxiom1)
  exact h52
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
  have h57 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → False))
  have h56 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := propLogic25 (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h57 (fact2 branchAxiom1)
  exact h56
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
  have h59 : (TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))
  have h58 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := propLogic8 (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) h59 (fact32 branchAxiom1)
  exact h58
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
  have h61 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → False))
  have h60 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := propLogic13 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) h61 (fact2 branchAxiom1)
  exact h60
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
  have h63 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → False))
  have h62 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := propLogic13 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) h63 (fact2 branchAxiom1)
  exact h62
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
  have h65 : (TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)
    intro h1
    let : TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := h1
    exact («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))
  have h64 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := propLogic6 (TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) h65 (fact35 branchAxiom1)
  exact h64
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
  have h67 : (TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))
  have h66 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := propLogic8 (T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) h67 (fact8 branchAxiom1)
  exact h66
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
  have h69 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → False)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → False))
  have h68 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := propLogic13 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) h69 (fact2 branchAxiom1)
  exact h68
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
  have h71 : (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)
    intro h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))
  have h70 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := propLogic6 (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) h71 (fact3 branchAxiom1)
  exact h70
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
  have h73 : (DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)
    intro h1
    let : DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := h1
    exact («conditional_rule.discrete-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))
  have h72 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := propLogic6 (DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) h73 (fact38 branchAxiom1)
  exact h72
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
  have h75 : (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))
  have h74 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := propLogic6 (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) h75 (fact23 branchAxiom1)
  exact h74
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
  have h77 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))
  have h76 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := propLogic6 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) h77 (fact41 branchAxiom1)
  exact h76
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := by
  have h79 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    exact («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1))))
  have h78 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) := propLogic90 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h79 (fact2 branchAxiom1) (fact20 branchAxiom1)
  exact h78
end conditionalProof4
open conditionalProof4 in
theorem conditionalWitness4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ (¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ (¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ (¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ (¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosArcSpace branchAxiom1)))) :=
  ⟨(fact3 branchAxiom1), (fact4 branchAxiom1), (fact8 branchAxiom1), (fact9 branchAxiom1), (fact10 branchAxiom1), (fact16 branchAxiom1), (fact17 branchAxiom1), (fact18 branchAxiom1), (fact19 branchAxiom1), (fact23 branchAxiom1), (fact25 branchAxiom1), (fact27 branchAxiom1), (fact29 branchAxiom1), (fact31 branchAxiom1), (fact6 branchAxiom1), (fact7 branchAxiom1), (fact32 branchAxiom1), (fact33 branchAxiom1), (fact34 branchAxiom1), (fact35 branchAxiom1), (fact36 branchAxiom1), (fact37 branchAxiom1), (fact38 branchAxiom1), (fact39 branchAxiom1), (fact40 branchAxiom1), (fact41 branchAxiom1), (fact42 branchAxiom1), (fact43 branchAxiom1)⟩

namespace conditionalProof11
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := TopologyByExample.S2MillerRefinements.MillerArensSquare.t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T1Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := by
  have h3 : (T2Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (T1Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1
    let : T2Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h2 : T1Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := propLogic1 (T1Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (T2Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h3 (fact0 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := by
  have h4 : (T1Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (T0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h1 : T0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := propLogic1 (T0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (T1Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h4 (fact1 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(T25Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := TopologyByExample.S2MillerRefinements.MillerArensSquare.not_t25Space branchAxiom1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h6 : (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (T25Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h5 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic6 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (T25Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h6 (fact3 branchAxiom1)
  exact h5
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(RegularSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h8 : (T0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (RegularSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (T25Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1 h2
    let : T0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    let : RegularSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h2
    exact («conditional_rule.t0-regular-implies-urysohn» (X := X) : T25Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h7 : ¬(RegularSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic11 (RegularSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (T0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (T25Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h8 (fact2 branchAxiom1) (fact3 branchAxiom1)
  exact h7
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyRegularSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h10 : (CompletelyRegularSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (T0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    let : T0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h9 : ¬(CompletelyRegularSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic7 (CompletelyRegularSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (T0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h10 (fact2 branchAxiom1) (fact4 branchAxiom1)
  exact h9
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : R0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := by
  have h13 : (T1Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (R0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    exact («conditional_rule.t1-implies-r0» (X := X) : R0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h12 : R0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := propLogic1 (R0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (T1Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h13 (fact1 branchAxiom1)
  exact h12
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(NormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h14 : (NormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (R0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1 h2
    let : NormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    let : R0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h2
    exact («conditional_rule.normal-r0-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h11 : ¬(NormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic9 (CompletelyRegularSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (NormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (R0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h14 (fact7 branchAxiom1) (fact6 branchAxiom1)
  exact h11
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h16 : (CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (NormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1
    let : CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h15 : ¬(CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic6 (CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (NormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h16 (fact8 branchAxiom1)
  exact h15
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h18 : (PerfectlyNormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h17 : ¬(PerfectlyNormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic8 (CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h18 (fact9 branchAxiom1)
  exact h17
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := TopologyByExample.S2MillerRefinements.MillerArensSquare.biconnectedSpace branchAxiom1
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := by
  have h20 : (TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (PreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1
    let : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    exact («conditional_rule.biconnected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h19 : PreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := propLogic0 (TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (PreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h20 (fact11 branchAxiom1)
  exact h19
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := TopologyByExample.S2MillerRefinements.MillerArensSquare.not_stronglyConnectedSpace branchAxiom1
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h22 : (TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1 h2
    let : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h2
    exact («conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h21 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic27 (TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h22 (fact11 branchAxiom1) (fact13 branchAxiom1)
  exact h21
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h24 : (TopologyByExample.ArcConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1
    let : TopologyByExample.ArcConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h23 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic6 (TopologyByExample.ArcConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h24 (fact14 branchAxiom1)
  exact h23
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h26 : (TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1 h2
    let : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    let : LocallyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h2
    exact («conditional_rule.biconnected-locally-connected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h25 : ¬(LocallyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic27 (TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h26 (fact11 branchAxiom1) (fact13 branchAxiom1)
  exact h25
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h28 : (LocallyPathConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h27 : ¬(LocallyPathConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic8 (LocallyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h28 (fact16 branchAxiom1)
  exact h27
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h30 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h29 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic6 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h30 (fact17 branchAxiom1)
  exact h29
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := TopologyByExample.S2MillerRefinements.MillerArensSquare.not_hasDispersionPoint branchAxiom1
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := by
  have h32 : (TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (T2Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1 h2
    let : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    let : T2Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h2
    exact («conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h31 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := propLogic4 (TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (T2Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h32 (fact11 branchAxiom1) (fact0 branchAxiom1)
  exact h31
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Subsingleton (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h35 : Nonempty (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := TopologyByExample.S2MillerRefinements.MillerArensSquare.nonempty branchAxiom1
  have h36 : (Subsingleton (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * - h35
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    let : Nonempty (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h35
    intro h1
    let : Subsingleton (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    exact («conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := X) : TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h34 : ¬(Subsingleton (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic8 (TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (Subsingleton (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h36 (fact19 branchAxiom1)
  exact h34
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h37 : (PreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (Subsingleton (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h2
    exact («conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h33 : ¬(TotallyDisconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic32 (PreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (Subsingleton (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h37 (fact12 branchAxiom1) (fact21 branchAxiom1)
  exact h33
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TotallySeparatedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h39 : (TotallySeparatedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (T25Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    exact («conditional_rule.totally-separated-implies-urysohn» (X := X) : T25Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h38 : ¬(TotallySeparatedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic6 (TotallySeparatedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (T25Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h39 (fact3 branchAxiom1)
  exact h38
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h41 : (ZeroDimensionalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (T0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (TotallySeparatedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1 h2
    let : ZeroDimensionalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    let : T0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h40 : ¬(ZeroDimensionalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic10 (T0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h41 (fact2 branchAxiom1) (fact23 branchAxiom1)
  exact h40
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h43 : (TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1 h2
    let : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h2
    exact («conditional_rule.biconnected-scattered-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h42 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic27 (TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h43 (fact11 branchAxiom1) (fact13 branchAxiom1)
  exact h42
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(DiscreteTopology (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h45 : (DiscreteTopology (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h44 : ¬(DiscreteTopology (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic6 (DiscreteTopology (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h45 (fact16 branchAxiom1)
  exact h44
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SubmetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h48 : (TopologyByExample.SubmetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1
    let : TopologyByExample.SubmetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    exact («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h47 : ¬(TopologyByExample.SubmetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic8 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (TopologyByExample.SubmetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h48 (fact4 branchAxiom1)
  exact h47
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h49 : (TopologicalSpace.MetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (TopologyByExample.SubmetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-submetrizable» (X := X) : TopologyByExample.SubmetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h46 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic6 (TopologicalSpace.MetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (TopologyByExample.SubmetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h49 (fact27 branchAxiom1)
  exact h46
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
  have h51 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))
  have h50 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) := propLogic6 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) h51 (fact28 branchAxiom1)
  exact h50
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1) := TopologyByExample.S2MillerRefinements.MillerArensSquare.countablyMetacompactSpace branchAxiom1
end conditionalProof11
open conditionalProof11 in
theorem conditionalWitness11 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : (T0Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) ∧ (T1Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) ∧ (T2Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) ∧ (¬(T25Space (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (¬(RegularSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (¬(CompletelyRegularSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (¬(NormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (PreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (¬(DiscreteTopology (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1))) ∧ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare branchAxiom1)) :=
  ⟨(fact2 branchAxiom1), (fact1 branchAxiom1), (fact0 branchAxiom1), (fact3 branchAxiom1), (fact4 branchAxiom1), (fact5 branchAxiom1), (fact6 branchAxiom1), (fact8 branchAxiom1), (fact9 branchAxiom1), (fact10 branchAxiom1), (fact12 branchAxiom1), (fact14 branchAxiom1), (fact15 branchAxiom1), (fact16 branchAxiom1), (fact17 branchAxiom1), (fact18 branchAxiom1), (fact11 branchAxiom1), (fact19 branchAxiom1), (fact13 branchAxiom1), (fact20 branchAxiom1), (fact22 branchAxiom1), (fact23 branchAxiom1), (fact24 branchAxiom1), (fact25 branchAxiom1), (fact26 branchAxiom1), (fact28 branchAxiom1), (fact29 branchAxiom1), (fact30 branchAxiom1)⟩

namespace conditionalProof12
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet := TopologyByExample.MillerBiconnectedSet.metrizableSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space TopologyByExample.MillerBiconnectedSet := by
  have h4 : (TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet) → (T2Space TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.MillerBiconnectedSet)
  have h3 : T2Space TopologyByExample.MillerBiconnectedSet := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet) (T2Space TopologyByExample.MillerBiconnectedSet) h4 (fact0 branchAxiom1)
  exact h3
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T1Space TopologyByExample.MillerBiconnectedSet := by
  have h5 : (T2Space TopologyByExample.MillerBiconnectedSet) → (T1Space TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1
    let : T2Space TopologyByExample.MillerBiconnectedSet := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.MillerBiconnectedSet)
  have h2 : T1Space TopologyByExample.MillerBiconnectedSet := propLogic1 (T1Space TopologyByExample.MillerBiconnectedSet) (T2Space TopologyByExample.MillerBiconnectedSet) h5 (fact1 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T0Space TopologyByExample.MillerBiconnectedSet := by
  have h6 : (T1Space TopologyByExample.MillerBiconnectedSet) → (T0Space TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1
    let : T1Space TopologyByExample.MillerBiconnectedSet := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.MillerBiconnectedSet)
  have h1 : T0Space TopologyByExample.MillerBiconnectedSet := propLogic1 (T0Space TopologyByExample.MillerBiconnectedSet) (T1Space TopologyByExample.MillerBiconnectedSet) h6 (fact2 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.SubmetrizableSpace TopologyByExample.MillerBiconnectedSet := by
  have h10 : (TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet) → (TopologyByExample.SubmetrizableSpace TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet := h1
    exact («conditional_rule.metrizable-implies-submetrizable» (X := X) : TopologyByExample.SubmetrizableSpace TopologyByExample.MillerBiconnectedSet)
  have h9 : TopologyByExample.SubmetrizableSpace TopologyByExample.MillerBiconnectedSet := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet) (TopologyByExample.SubmetrizableSpace TopologyByExample.MillerBiconnectedSet) h10 (fact0 branchAxiom1)
  exact h9
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MillerBiconnectedSet := by
  have h11 : (TopologyByExample.SubmetrizableSpace TopologyByExample.MillerBiconnectedSet) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1
    let : TopologyByExample.SubmetrizableSpace TopologyByExample.MillerBiconnectedSet := h1
    exact («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MillerBiconnectedSet)
  have h8 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MillerBiconnectedSet := propLogic1 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MillerBiconnectedSet) (TopologyByExample.SubmetrizableSpace TopologyByExample.MillerBiconnectedSet) h11 (fact4 branchAxiom1)
  exact h8
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T25Space TopologyByExample.MillerBiconnectedSet := by
  have h12 : (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MillerBiconnectedSet) → (T25Space TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MillerBiconnectedSet := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space TopologyByExample.MillerBiconnectedSet)
  have h7 : T25Space TopologyByExample.MillerBiconnectedSet := propLogic0 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MillerBiconnectedSet) (T25Space TopologyByExample.MillerBiconnectedSet) h12 (fact5 branchAxiom1)
  exact h7
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : RegularSpace TopologyByExample.MillerBiconnectedSet := by
  have h14 : (TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet) → (RegularSpace TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace TopologyByExample.MillerBiconnectedSet)
  have h13 : RegularSpace TopologyByExample.MillerBiconnectedSet := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet) (RegularSpace TopologyByExample.MillerBiconnectedSet) h14 (fact0 branchAxiom1)
  exact h13
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ParacompactSpace TopologyByExample.MillerBiconnectedSet := by
  have h18 : (TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet) → (ParacompactSpace TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet := h1
    exact («conditional_rule.metrizable-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.MillerBiconnectedSet)
  have h17 : ParacompactSpace TopologyByExample.MillerBiconnectedSet := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet) (ParacompactSpace TopologyByExample.MillerBiconnectedSet) h18 (fact0 branchAxiom1)
  exact h17
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : NormalSpace TopologyByExample.MillerBiconnectedSet := by
  have h19 : (ParacompactSpace TopologyByExample.MillerBiconnectedSet) → (T2Space TopologyByExample.MillerBiconnectedSet) → (NormalSpace TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1 h2
    let : ParacompactSpace TopologyByExample.MillerBiconnectedSet := h1
    let : T2Space TopologyByExample.MillerBiconnectedSet := h2
    exact («conditional_rule.paracompact-t2-implies-normal» (X := X) : NormalSpace TopologyByExample.MillerBiconnectedSet)
  have h16 : NormalSpace TopologyByExample.MillerBiconnectedSet := propLogic2 (NormalSpace TopologyByExample.MillerBiconnectedSet) (ParacompactSpace TopologyByExample.MillerBiconnectedSet) (T2Space TopologyByExample.MillerBiconnectedSet) h19 (fact8 branchAxiom1) (fact1 branchAxiom1)
  exact h16
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : R0Space TopologyByExample.MillerBiconnectedSet := by
  have h21 : (RegularSpace TopologyByExample.MillerBiconnectedSet) → (R0Space TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1
    let : RegularSpace TopologyByExample.MillerBiconnectedSet := h1
    exact («conditional_rule.regular-implies-r0» (X := X) : R0Space TopologyByExample.MillerBiconnectedSet)
  have h20 : R0Space TopologyByExample.MillerBiconnectedSet := propLogic1 (R0Space TopologyByExample.MillerBiconnectedSet) (RegularSpace TopologyByExample.MillerBiconnectedSet) h21 (fact7 branchAxiom1)
  exact h20
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyRegularSpace TopologyByExample.MillerBiconnectedSet := by
  have h22 : (NormalSpace TopologyByExample.MillerBiconnectedSet) → (R0Space TopologyByExample.MillerBiconnectedSet) → (CompletelyRegularSpace TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1 h2
    let : NormalSpace TopologyByExample.MillerBiconnectedSet := h1
    let : R0Space TopologyByExample.MillerBiconnectedSet := h2
    exact («conditional_rule.normal-r0-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.MillerBiconnectedSet)
  have h15 : CompletelyRegularSpace TopologyByExample.MillerBiconnectedSet := propLogic2 (CompletelyRegularSpace TopologyByExample.MillerBiconnectedSet) (NormalSpace TopologyByExample.MillerBiconnectedSet) (R0Space TopologyByExample.MillerBiconnectedSet) h22 (fact9 branchAxiom1) (fact10 branchAxiom1)
  exact h15
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : PerfectlyNormalSpace TopologyByExample.MillerBiconnectedSet := by
  have h25 : (TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet) → (PerfectlyNormalSpace TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.MillerBiconnectedSet)
  have h24 : PerfectlyNormalSpace TopologyByExample.MillerBiconnectedSet := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet) (PerfectlyNormalSpace TopologyByExample.MillerBiconnectedSet) h25 (fact0 branchAxiom1)
  exact h24
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyNormalSpace TopologyByExample.MillerBiconnectedSet := by
  have h26 : (PerfectlyNormalSpace TopologyByExample.MillerBiconnectedSet) → (CompletelyNormalSpace TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1
    let : PerfectlyNormalSpace TopologyByExample.MillerBiconnectedSet := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.MillerBiconnectedSet)
  have h23 : CompletelyNormalSpace TopologyByExample.MillerBiconnectedSet := propLogic1 (CompletelyNormalSpace TopologyByExample.MillerBiconnectedSet) (PerfectlyNormalSpace TopologyByExample.MillerBiconnectedSet) h26 (fact12 branchAxiom1)
  exact h23
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace TopologyByExample.MillerBiconnectedSet := TopologyByExample.MillerBiconnectedSet.biconnectedSpace branchAxiom1
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : PreconnectedSpace TopologyByExample.MillerBiconnectedSet := by
  have h28 : (TopologyByExample.BiconnectedSpace TopologyByExample.MillerBiconnectedSet) → (PreconnectedSpace TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1
    let : TopologyByExample.BiconnectedSpace TopologyByExample.MillerBiconnectedSet := h1
    exact («conditional_rule.biconnected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.MillerBiconnectedSet)
  have h27 : PreconnectedSpace TopologyByExample.MillerBiconnectedSet := propLogic0 (TopologyByExample.BiconnectedSpace TopologyByExample.MillerBiconnectedSet) (PreconnectedSpace TopologyByExample.MillerBiconnectedSet) h28 (fact14 branchAxiom1)
  exact h27
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.MillerBiconnectedSet) := TopologyByExample.MillerBiconnectedSet.not_hasDispersionPoint branchAxiom1
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Subsingleton TopologyByExample.MillerBiconnectedSet) := by
  have h32 : Nonempty TopologyByExample.MillerBiconnectedSet := TopologyByExample.MillerBiconnectedSet.nonempty branchAxiom1
  have h33 : (Subsingleton TopologyByExample.MillerBiconnectedSet) → (TopologyByExample.HasDispersionPoint TopologyByExample.MillerBiconnectedSet) := by
    clear * - h32
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    let : Nonempty TopologyByExample.MillerBiconnectedSet := h32
    intro h1
    let : Subsingleton TopologyByExample.MillerBiconnectedSet := h1
    exact («conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := X) : TopologyByExample.HasDispersionPoint TopologyByExample.MillerBiconnectedSet)
  have h31 : ¬(Subsingleton TopologyByExample.MillerBiconnectedSet) := propLogic8 (TopologyByExample.HasDispersionPoint TopologyByExample.MillerBiconnectedSet) (Subsingleton TopologyByExample.MillerBiconnectedSet) h33 (fact16 branchAxiom1)
  exact h31
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.MillerBiconnectedSet) := by
  have h34 : (TopologyByExample.BiconnectedSpace TopologyByExample.MillerBiconnectedSet) → (TopologyByExample.ArcConnectedSpace TopologyByExample.MillerBiconnectedSet) → (Subsingleton TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1 h2
    let : TopologyByExample.BiconnectedSpace TopologyByExample.MillerBiconnectedSet := h1
    let : TopologyByExample.ArcConnectedSpace TopologyByExample.MillerBiconnectedSet := h2
    exact («conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.MillerBiconnectedSet)
  have h30 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.MillerBiconnectedSet) := propLogic11 (TopologyByExample.ArcConnectedSpace TopologyByExample.MillerBiconnectedSet) (TopologyByExample.BiconnectedSpace TopologyByExample.MillerBiconnectedSet) (Subsingleton TopologyByExample.MillerBiconnectedSet) h34 (fact14 branchAxiom1) (fact17 branchAxiom1)
  exact h30
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MillerBiconnectedSet) := by
  have h35 : (T2Space TopologyByExample.MillerBiconnectedSet) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.MillerBiconnectedSet) → (TopologyByExample.ArcConnectedSpace TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1 h2
    let : T2Space TopologyByExample.MillerBiconnectedSet := h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.MillerBiconnectedSet := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace TopologyByExample.MillerBiconnectedSet)
  have h29 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MillerBiconnectedSet) := propLogic30 (TopologyByExample.ArcConnectedSpace TopologyByExample.MillerBiconnectedSet) (TopologyByExample.PathPreconnectedSpace TopologyByExample.MillerBiconnectedSet) (T2Space TopologyByExample.MillerBiconnectedSet) h35 (fact1 branchAxiom1) (fact18 branchAxiom1)
  exact h29
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyConnectedSpace TopologyByExample.MillerBiconnectedSet) := by
  have h37 : (TopologyByExample.BiconnectedSpace TopologyByExample.MillerBiconnectedSet) → (T2Space TopologyByExample.MillerBiconnectedSet) → (LocallyConnectedSpace TopologyByExample.MillerBiconnectedSet) → (Subsingleton TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1 h2 h3
    let : TopologyByExample.BiconnectedSpace TopologyByExample.MillerBiconnectedSet := h1
    let : T2Space TopologyByExample.MillerBiconnectedSet := h2
    let : LocallyConnectedSpace TopologyByExample.MillerBiconnectedSet := h3
    exact («conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.MillerBiconnectedSet)
  have h36 : ¬(LocallyConnectedSpace TopologyByExample.MillerBiconnectedSet) := propLogic34 (TopologyByExample.BiconnectedSpace TopologyByExample.MillerBiconnectedSet) (LocallyConnectedSpace TopologyByExample.MillerBiconnectedSet) (Subsingleton TopologyByExample.MillerBiconnectedSet) (T2Space TopologyByExample.MillerBiconnectedSet) h37 (fact14 branchAxiom1) (fact1 branchAxiom1) (fact17 branchAxiom1)
  exact h36
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace TopologyByExample.MillerBiconnectedSet) := by
  have h39 : (LocallyPathConnectedSpace TopologyByExample.MillerBiconnectedSet) → (LocallyConnectedSpace TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1
    let : LocallyPathConnectedSpace TopologyByExample.MillerBiconnectedSet := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.MillerBiconnectedSet)
  have h38 : ¬(LocallyPathConnectedSpace TopologyByExample.MillerBiconnectedSet) := propLogic8 (LocallyConnectedSpace TopologyByExample.MillerBiconnectedSet) (LocallyPathConnectedSpace TopologyByExample.MillerBiconnectedSet) h39 (fact20 branchAxiom1)
  exact h38
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MillerBiconnectedSet) := TopologyByExample.MillerBiconnectedSet.not_isCompletelyMetrizableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(DiscreteTopology TopologyByExample.MillerBiconnectedSet) := by
  have h42 : (DiscreteTopology TopologyByExample.MillerBiconnectedSet) → (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1
    let : DiscreteTopology TopologyByExample.MillerBiconnectedSet := h1
    exact («conditional_rule.discrete-implies-completely-metrizable» (X := X) : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MillerBiconnectedSet)
  have h41 : ¬(DiscreteTopology TopologyByExample.MillerBiconnectedSet) := propLogic8 (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MillerBiconnectedSet) (DiscreteTopology TopologyByExample.MillerBiconnectedSet) h42 (fact22 branchAxiom1)
  exact h41
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MillerBiconnectedSet) := by
  have h43 : (TopologyByExample.BiconnectedSpace TopologyByExample.MillerBiconnectedSet) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MillerBiconnectedSet) → (DiscreteTopology TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1 h2
    let : TopologyByExample.BiconnectedSpace TopologyByExample.MillerBiconnectedSet := h1
    let : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MillerBiconnectedSet := h2
    exact («conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.MillerBiconnectedSet)
  have h40 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MillerBiconnectedSet) := propLogic32 (TopologyByExample.BiconnectedSpace TopologyByExample.MillerBiconnectedSet) (DiscreteTopology TopologyByExample.MillerBiconnectedSet) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MillerBiconnectedSet) h43 (fact14 branchAxiom1) (fact23 branchAxiom1)
  exact h40
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.MillerBiconnectedSet) := by
  have h45 : (TopologyByExample.StronglyConnectedSpace TopologyByExample.MillerBiconnectedSet) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MillerBiconnectedSet) → (Subsingleton TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.MillerBiconnectedSet := h1
    let : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MillerBiconnectedSet := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.MillerBiconnectedSet)
  have h44 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.MillerBiconnectedSet) := propLogic31 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MillerBiconnectedSet) (TopologyByExample.StronglyConnectedSpace TopologyByExample.MillerBiconnectedSet) (Subsingleton TopologyByExample.MillerBiconnectedSet) h45 (fact5 branchAxiom1) (fact17 branchAxiom1)
  exact h44
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MillerBiconnectedSet := by
  have h47 : (TopologyByExample.BiconnectedSpace TopologyByExample.MillerBiconnectedSet) → (T2Space TopologyByExample.MillerBiconnectedSet) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1 h2
    let : TopologyByExample.BiconnectedSpace TopologyByExample.MillerBiconnectedSet := h1
    let : T2Space TopologyByExample.MillerBiconnectedSet := h2
    exact («conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MillerBiconnectedSet)
  have h46 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MillerBiconnectedSet := propLogic4 (TopologyByExample.BiconnectedSpace TopologyByExample.MillerBiconnectedSet) (T2Space TopologyByExample.MillerBiconnectedSet) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MillerBiconnectedSet) h47 (fact14 branchAxiom1) (fact1 branchAxiom1)
  exact h46
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace TopologyByExample.MillerBiconnectedSet) := by
  have h49 : (PreconnectedSpace TopologyByExample.MillerBiconnectedSet) → (TotallyDisconnectedSpace TopologyByExample.MillerBiconnectedSet) → (DiscreteTopology TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.MillerBiconnectedSet := h1
    let : TotallyDisconnectedSpace TopologyByExample.MillerBiconnectedSet := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.MillerBiconnectedSet)
  have h48 : ¬(TotallyDisconnectedSpace TopologyByExample.MillerBiconnectedSet) := propLogic32 (PreconnectedSpace TopologyByExample.MillerBiconnectedSet) (DiscreteTopology TopologyByExample.MillerBiconnectedSet) (TotallyDisconnectedSpace TopologyByExample.MillerBiconnectedSet) h49 (fact15 branchAxiom1) (fact23 branchAxiom1)
  exact h48
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TotallySeparatedSpace TopologyByExample.MillerBiconnectedSet) := by
  have h51 : (TotallySeparatedSpace TopologyByExample.MillerBiconnectedSet) → (TotallyDisconnectedSpace TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1
    let : TotallySeparatedSpace TopologyByExample.MillerBiconnectedSet := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.MillerBiconnectedSet)
  have h50 : ¬(TotallySeparatedSpace TopologyByExample.MillerBiconnectedSet) := propLogic8 (TotallyDisconnectedSpace TopologyByExample.MillerBiconnectedSet) (TotallySeparatedSpace TopologyByExample.MillerBiconnectedSet) h51 (fact27 branchAxiom1)
  exact h50
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace TopologyByExample.MillerBiconnectedSet) := by
  have h53 : (ZeroDimensionalSpace TopologyByExample.MillerBiconnectedSet) → (T0Space TopologyByExample.MillerBiconnectedSet) → (TotallySeparatedSpace TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1 h2
    let : ZeroDimensionalSpace TopologyByExample.MillerBiconnectedSet := h1
    let : T0Space TopologyByExample.MillerBiconnectedSet := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace TopologyByExample.MillerBiconnectedSet)
  have h52 : ¬(ZeroDimensionalSpace TopologyByExample.MillerBiconnectedSet) := propLogic10 (T0Space TopologyByExample.MillerBiconnectedSet) (TotallySeparatedSpace TopologyByExample.MillerBiconnectedSet) (ZeroDimensionalSpace TopologyByExample.MillerBiconnectedSet) h53 (fact3 branchAxiom1) (fact28 branchAxiom1)
  exact h52
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MillerBiconnectedSet) := by
  have h55 : (TopologyByExample.ScatteredSpace TopologyByExample.MillerBiconnectedSet) → (TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet) → (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.MillerBiconnectedSet := h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet := h2
    exact («conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := X) : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MillerBiconnectedSet)
  have h54 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MillerBiconnectedSet) := propLogic42 (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MillerBiconnectedSet) (TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet) (TopologyByExample.ScatteredSpace TopologyByExample.MillerBiconnectedSet) h55 (fact0 branchAxiom1) (fact22 branchAxiom1)
  exact h54
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyParacompactSpace TopologyByExample.MillerBiconnectedSet := by
  have h58 : (PerfectlyNormalSpace TopologyByExample.MillerBiconnectedSet) → (TopologyByExample.CountablyParacompactSpace TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1
    let : PerfectlyNormalSpace TopologyByExample.MillerBiconnectedSet := h1
    exact («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace TopologyByExample.MillerBiconnectedSet)
  have h57 : TopologyByExample.CountablyParacompactSpace TopologyByExample.MillerBiconnectedSet := propLogic1 (TopologyByExample.CountablyParacompactSpace TopologyByExample.MillerBiconnectedSet) (PerfectlyNormalSpace TopologyByExample.MillerBiconnectedSet) h58 (fact12 branchAxiom1)
  exact h57
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MillerBiconnectedSet := by
  have h59 : (TopologyByExample.CountablyParacompactSpace TopologyByExample.MillerBiconnectedSet) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.MillerBiconnectedSet) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerBiconnectedSet
    intro h1
    let : TopologyByExample.CountablyParacompactSpace TopologyByExample.MillerBiconnectedSet := h1
    exact («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MillerBiconnectedSet)
  have h56 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MillerBiconnectedSet := propLogic1 (TopologyByExample.CountablyMetacompactSpace TopologyByExample.MillerBiconnectedSet) (TopologyByExample.CountablyParacompactSpace TopologyByExample.MillerBiconnectedSet) h59 (fact31 branchAxiom1)
  exact h56
end conditionalProof12
open conditionalProof12 in
theorem conditionalWitness12 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : (T0Space TopologyByExample.MillerBiconnectedSet) ∧ (T1Space TopologyByExample.MillerBiconnectedSet) ∧ (T2Space TopologyByExample.MillerBiconnectedSet) ∧ (T25Space TopologyByExample.MillerBiconnectedSet) ∧ (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MillerBiconnectedSet) ∧ (RegularSpace TopologyByExample.MillerBiconnectedSet) ∧ (CompletelyRegularSpace TopologyByExample.MillerBiconnectedSet) ∧ (NormalSpace TopologyByExample.MillerBiconnectedSet) ∧ (CompletelyNormalSpace TopologyByExample.MillerBiconnectedSet) ∧ (PerfectlyNormalSpace TopologyByExample.MillerBiconnectedSet) ∧ (PreconnectedSpace TopologyByExample.MillerBiconnectedSet) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MillerBiconnectedSet)) ∧ (¬(TopologyByExample.ArcConnectedSpace TopologyByExample.MillerBiconnectedSet)) ∧ (¬(LocallyConnectedSpace TopologyByExample.MillerBiconnectedSet)) ∧ (¬(LocallyPathConnectedSpace TopologyByExample.MillerBiconnectedSet)) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MillerBiconnectedSet)) ∧ (TopologyByExample.BiconnectedSpace TopologyByExample.MillerBiconnectedSet) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.MillerBiconnectedSet)) ∧ (¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.MillerBiconnectedSet)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MillerBiconnectedSet) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.MillerBiconnectedSet)) ∧ (¬(TotallySeparatedSpace TopologyByExample.MillerBiconnectedSet)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.MillerBiconnectedSet)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.MillerBiconnectedSet)) ∧ (¬(DiscreteTopology TopologyByExample.MillerBiconnectedSet)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MillerBiconnectedSet)) ∧ (TopologyByExample.CountablyMetacompactSpace TopologyByExample.MillerBiconnectedSet) :=
  ⟨(fact3 branchAxiom1), (fact2 branchAxiom1), (fact1 branchAxiom1), (fact6 branchAxiom1), (fact5 branchAxiom1), (fact7 branchAxiom1), (fact11 branchAxiom1), (fact9 branchAxiom1), (fact13 branchAxiom1), (fact12 branchAxiom1), (fact15 branchAxiom1), (fact19 branchAxiom1), (fact18 branchAxiom1), (fact20 branchAxiom1), (fact21 branchAxiom1), (fact24 branchAxiom1), (fact14 branchAxiom1), (fact16 branchAxiom1), (fact25 branchAxiom1), (fact26 branchAxiom1), (fact27 branchAxiom1), (fact28 branchAxiom1), (fact29 branchAxiom1), (fact30 branchAxiom1), (fact23 branchAxiom1), (fact0 branchAxiom1), (fact22 branchAxiom1), (fact32 branchAxiom1)⟩

namespace conditionalProof20
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T1Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := by
  have h3 : (T2Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (T1Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1
    let : T2Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h2 : T1Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := propLogic1 (T1Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (T2Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h3 (fact0 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T0Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := by
  have h4 : (T1Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (T0Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h1 : T0Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := propLogic1 (T0Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (T1Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h4 (fact1 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.functionallyHausdorffSpace branchAxiom1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T25Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := by
  have h6 : (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (T25Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h5 : T25Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := propLogic0 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (T25Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h6 (fact3 branchAxiom1)
  exact h5
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : RegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.regularSpace branchAxiom1
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyRegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.not_completelyRegularSpace branchAxiom1
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : R0Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := by
  have h9 : (RegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (R0Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1
    let : RegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    exact («conditional_rule.regular-implies-r0» (X := X) : R0Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h8 : R0Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := propLogic1 (R0Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (RegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h9 (fact5 branchAxiom1)
  exact h8
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(NormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
  have h10 : (NormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (R0Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1 h2
    let : NormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    let : R0Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h2
    exact («conditional_rule.normal-r0-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h7 : ¬(NormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := propLogic9 (CompletelyRegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (NormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (R0Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h10 (fact7 branchAxiom1) (fact6 branchAxiom1)
  exact h7
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
  have h12 : (CompletelyNormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (NormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1
    let : CompletelyNormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h11 : ¬(CompletelyNormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := propLogic6 (CompletelyNormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (NormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h12 (fact8 branchAxiom1)
  exact h11
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
  have h15 : (TopologyByExample.CountablyParacompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1
    let : TopologyByExample.CountablyParacompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    exact («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h14 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := propLogic8 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h15 (fact10 branchAxiom1)
  exact h14
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
  have h16 : (PerfectlyNormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h13 : ¬(PerfectlyNormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h16 (fact11 branchAxiom1)
  exact h13
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.biconnectedSpace branchAxiom1
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := by
  have h18 : (TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (PreconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1
    let : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    exact («conditional_rule.biconnected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h17 : PreconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := propLogic0 (TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (PreconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h18 (fact13 branchAxiom1)
  exact h17
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := by
  have h21 : (TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (T2Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1 h2
    let : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    let : T2Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h2
    exact («conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h20 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := propLogic4 (TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (T2Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h21 (fact13 branchAxiom1) (fact0 branchAxiom1)
  exact h20
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.not_hasDispersionPoint branchAxiom1
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
  have h23 : Nonempty (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.nonempty branchAxiom1
  have h24 : (Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (TopologyByExample.HasDispersionPoint (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * - h23
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    let : Nonempty (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h23
    intro h1
    let : Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    exact («conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := X) : TopologyByExample.HasDispersionPoint (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h22 : ¬(Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := propLogic8 (TopologyByExample.HasDispersionPoint (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h24 (fact16 branchAxiom1)
  exact h22
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
  have h25 : (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h2
    exact («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h19 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := propLogic33 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h25 (fact15 branchAxiom1) (fact17 branchAxiom1)
  exact h19
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
  have h27 : (TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1 h2
    let : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    let : TopologyByExample.ArcConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h2
    exact («conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h26 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := propLogic11 (TopologyByExample.ArcConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h27 (fact13 branchAxiom1) (fact17 branchAxiom1)
  exact h26
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
  have h29 : (TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (T2Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1 h2 h3
    let : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    let : T2Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h2
    let : LocallyConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h3
    exact («conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h28 : ¬(LocallyConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := propLogic34 (TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (T2Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h29 (fact13 branchAxiom1) (fact0 branchAxiom1) (fact17 branchAxiom1)
  exact h28
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
  have h31 : (LocallyPathConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h30 : ¬(LocallyPathConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := propLogic8 (LocallyConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h31 (fact20 branchAxiom1)
  exact h30
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(WeaklyLocallyCompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
  have h35 : (RegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (WeaklyLocallyCompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1 h2
    let : RegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    let : WeaklyLocallyCompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h2
    exact («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h34 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := propLogic50 (CompletelyRegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (RegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h35 (fact5 branchAxiom1) (fact6 branchAxiom1)
  exact h34
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(DiscreteTopology (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
  have h36 : (DiscreteTopology (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (WeaklyLocallyCompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h33 : ¬(DiscreteTopology (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := propLogic6 (DiscreteTopology (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h36 (fact22 branchAxiom1)
  exact h33
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
  have h37 : (TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (DiscreteTopology (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1 h2
    let : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h2
    exact («conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h32 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := propLogic32 (TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (DiscreteTopology (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h37 (fact13 branchAxiom1) (fact23 branchAxiom1)
  exact h32
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
  have h39 : (TopologyByExample.StronglyConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h38 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := propLogic31 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h39 (fact3 branchAxiom1) (fact17 branchAxiom1)
  exact h38
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
  have h41 : (PreconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h2
    exact («conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h40 : ¬(TotallyDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := propLogic32 (PreconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (Subsingleton (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h41 (fact14 branchAxiom1) (fact17 branchAxiom1)
  exact h40
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TotallySeparatedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
  have h43 : (TotallySeparatedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h42 : ¬(TotallySeparatedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := propLogic8 (TotallyDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h43 (fact26 branchAxiom1)
  exact h42
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
  have h45 : (ZeroDimensionalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1
    let : ZeroDimensionalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h44 : ¬(ZeroDimensionalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := propLogic8 (CompletelyRegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h45 (fact6 branchAxiom1)
  exact h44
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
  have h47 : (TopologyByExample.ScatteredSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (T1Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1 h2
    let : TopologyByExample.ScatteredSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    let : T1Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h46 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := propLogic5 (TopologyByExample.ScatteredSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (T1Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h47 (fact1 branchAxiom1) (fact26 branchAxiom1)
  exact h46
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
  have h49 : (TopologicalSpace.MetrizableSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h48 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := propLogic6 (TopologicalSpace.MetrizableSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h49 (fact12 branchAxiom1)
  exact h48
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
  have h51 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))
  have h50 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) := propLogic6 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) h51 (fact30 branchAxiom1)
  exact h50
end conditionalProof20
open conditionalProof20 in
theorem conditionalWitness20 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : (T0Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) ∧ (T1Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) ∧ (T2Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) ∧ (T25Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) ∧ (RegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) ∧ (¬(CompletelyRegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))) ∧ (¬(NormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))) ∧ (PreconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))) ∧ (TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1)) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))) ∧ (¬(DiscreteTopology (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp branchAxiom1))) :=
  ⟨(fact2 branchAxiom1), (fact1 branchAxiom1), (fact0 branchAxiom1), (fact4 branchAxiom1), (fact3 branchAxiom1), (fact5 branchAxiom1), (fact6 branchAxiom1), (fact8 branchAxiom1), (fact9 branchAxiom1), (fact12 branchAxiom1), (fact14 branchAxiom1), (fact18 branchAxiom1), (fact19 branchAxiom1), (fact20 branchAxiom1), (fact21 branchAxiom1), (fact24 branchAxiom1), (fact13 branchAxiom1), (fact16 branchAxiom1), (fact25 branchAxiom1), (fact15 branchAxiom1), (fact26 branchAxiom1), (fact27 branchAxiom1), (fact28 branchAxiom1), (fact29 branchAxiom1), (fact23 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1), (fact10 branchAxiom1)⟩

namespace conditionalProof34
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := by
  have h4 : (T2Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (T1Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1
    let : T2Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h3 : T1Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := propLogic1 (T1Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h4 (fact0 branchAxiom1)
  exact h3
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := by
  have h5 : (T1Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (T0Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h2 : T0Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := propLogic1 (T0Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h5 (fact1 branchAxiom1)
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
  have h7 : TopologyByExample.ScatteredSpace ℕ := propLogic0 (DiscreteTopology ℕ) (TopologyByExample.ScatteredSpace ℕ) h9 (fact3 branchAxiom1)
  exact h7
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space ℕ := by
  have h10 : (TopologyByExample.ScatteredSpace ℕ) → (T0Space ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : TopologyByExample.ScatteredSpace ℕ := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space ℕ)
  have h6 : T0Space ℕ := propLogic0 (TopologyByExample.ScatteredSpace ℕ) (T0Space ℕ) h10 (fact4 branchAxiom1)
  exact h6
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := by
  have h11 : (T0Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (T0Space ℕ) → (T0Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    intro h1 h2
    let : T0Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    let : T0Space ℕ := h2
    exact («conditional_rule.product-t0.forward» (X := X) (Y := Y) : T0Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))
  have h1 : T0Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := propLogic2 (T0Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (T0Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (T0Space ℕ) h11 (fact2 branchAxiom1) (fact5 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace ℕ := by
  have h16 : (DiscreteTopology ℕ) → (TopologicalSpace.MetrizableSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : DiscreteTopology ℕ := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace ℕ)
  have h15 : TopologicalSpace.MetrizableSpace ℕ := propLogic0 (DiscreteTopology ℕ) (TopologicalSpace.MetrizableSpace ℕ) h16 (fact3 branchAxiom1)
  exact h15
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ℕ := by
  have h17 : (TopologicalSpace.MetrizableSpace ℕ) → (T2Space ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℕ := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space ℕ)
  have h14 : T2Space ℕ := propLogic0 (TopologicalSpace.MetrizableSpace ℕ) (T2Space ℕ) h17 (fact7 branchAxiom1)
  exact h14
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ℕ := by
  have h18 : (T2Space ℕ) → (T1Space ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : T2Space ℕ := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space ℕ)
  have h13 : T1Space ℕ := propLogic1 (T1Space ℕ) (T2Space ℕ) h18 (fact8 branchAxiom1)
  exact h13
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := by
  have h19 : (T1Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (T1Space ℕ) → (T1Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    intro h1 h2
    let : T1Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    let : T1Space ℕ := h2
    exact («conditional_rule.product-t1.forward» (X := X) (Y := Y) : T1Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))
  have h12 : T1Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := propLogic2 (T1Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (T1Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (T1Space ℕ) h19 (fact1 branchAxiom1) (fact9 branchAxiom1)
  exact h12
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := by
  have h21 : (T2Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (T2Space ℕ) → (T2Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    intro h1 h2
    let : T2Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    let : T2Space ℕ := h2
    exact («conditional_rule.product-t2.forward» (X := X) (Y := Y) : T2Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))
  have h20 : T2Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := propLogic2 (T2Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (T2Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (T2Space ℕ) h21 (fact0 branchAxiom1) (fact8 branchAxiom1)
  exact h20
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := by
  have h27 : (CompletelyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (NormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1
    let : CompletelyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h26 : NormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := propLogic0 (CompletelyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h27 (fact12 branchAxiom1)
  exact h26
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : R0Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := by
  have h29 : (T1Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (R0Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1
    let : T1Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    exact («conditional_rule.t1-implies-r0» (X := X) : R0Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h28 : R0Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := propLogic1 (R0Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h29 (fact1 branchAxiom1)
  exact h28
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := by
  have h30 : (NormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (R0Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1 h2
    let : NormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    let : R0Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h2
    exact («conditional_rule.normal-r0-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h25 : CompletelyRegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := propLogic2 (CompletelyRegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (R0Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h30 (fact13 branchAxiom1) (fact14 branchAxiom1)
  exact h25
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := by
  have h31 : (CompletelyRegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (T0Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    let : T0Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h24 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := propLogic3 (CompletelyRegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (T0Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h31 (fact15 branchAxiom1) (fact2 branchAxiom1)
  exact h24
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := by
  have h32 : (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (T25Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h23 : T25Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := propLogic0 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (T25Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h32 (fact16 branchAxiom1)
  exact h23
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ℕ := by
  have h35 : (TopologicalSpace.MetrizableSpace ℕ) → (RegularSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℕ := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace ℕ)
  have h34 : RegularSpace ℕ := propLogic0 (TopologicalSpace.MetrizableSpace ℕ) (RegularSpace ℕ) h35 (fact7 branchAxiom1)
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
  have h33 : T25Space ℕ := propLogic26 (RegularSpace ℕ) (T0Space ℕ) (T25Space ℕ) h36 (fact5 branchAxiom1) (fact18 branchAxiom1)
  exact h33
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := by
  have h37 : (T25Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (T25Space ℕ) → (T25Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    intro h1 h2
    let : T25Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    let : T25Space ℕ := h2
    exact («conditional_rule.product-urysohn.forward» (X := X) (Y := Y) : T25Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))
  have h22 : T25Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := propLogic2 (T25Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (T25Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (T25Space ℕ) h37 (fact17 branchAxiom1) (fact19 branchAxiom1)
  exact h22
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ℕ := by
  have h42 : (DiscreteTopology ℕ) → (ZeroDimensionalSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : DiscreteTopology ℕ := h1
    exact («conditional_rule.discrete-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace ℕ)
  have h41 : ZeroDimensionalSpace ℕ := propLogic0 (DiscreteTopology ℕ) (ZeroDimensionalSpace ℕ) h42 (fact3 branchAxiom1)
  exact h41
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ℕ := by
  have h43 : (ZeroDimensionalSpace ℕ) → (CompletelyRegularSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : ZeroDimensionalSpace ℕ := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace ℕ)
  have h40 : CompletelyRegularSpace ℕ := propLogic1 (CompletelyRegularSpace ℕ) (ZeroDimensionalSpace ℕ) h43 (fact21 branchAxiom1)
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
  have h39 : TopologyByExample.FunctionallyHausdorffSpace ℕ := propLogic3 (CompletelyRegularSpace ℕ) (TopologyByExample.FunctionallyHausdorffSpace ℕ) (T0Space ℕ) h44 (fact22 branchAxiom1) (fact5 branchAxiom1)
  exact h39
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := by
  have h45 : (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace ℕ) → (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    intro h1 h2
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace ℕ := h2
    exact («conditional_rule.product-functionally-hausdorff.forward» (X := X) (Y := Y) : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))
  have h38 : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := propLogic2 (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace ℕ) h45 (fact16 branchAxiom1) (fact23 branchAxiom1)
  exact h38
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := by
  have h48 : (CompletelyRegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (RegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1
    let : CompletelyRegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h47 : RegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := propLogic0 (CompletelyRegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (RegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h48 (fact15 branchAxiom1)
  exact h47
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := by
  have h49 : (RegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (RegularSpace ℕ) → (RegularSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    intro h1 h2
    let : RegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    let : RegularSpace ℕ := h2
    exact («conditional_rule.product-regular.forward» (X := X) (Y := Y) : RegularSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))
  have h46 : RegularSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := propLogic2 (RegularSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (RegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (RegularSpace ℕ) h49 (fact25 branchAxiom1) (fact18 branchAxiom1)
  exact h46
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := by
  have h51 : (CompletelyRegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (CompletelyRegularSpace ℕ) → (CompletelyRegularSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    let : CompletelyRegularSpace ℕ := h2
    exact («conditional_rule.product-completely-regular.forward» (X := X) (Y := Y) : CompletelyRegularSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))
  have h50 : CompletelyRegularSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := propLogic2 (CompletelyRegularSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (CompletelyRegularSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (CompletelyRegularSpace ℕ) h51 (fact15 branchAxiom1) (fact22 branchAxiom1)
  exact h50
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := by
  have h54 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h54
  have h53 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h54
    exact (inferInstance))
  have h55 : (((DiscreteTopology ℕ) → (NormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (NormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ ((DiscreteTopology ℕ) → (NormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) → (NormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)))) := by
    clear * - h53
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty ℕ := h53
    exact («conditional_rule.product-with-discrete-second-factor-normal» (X := X) (Y := Y) : ((DiscreteTopology ℕ) → (NormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (NormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ ((DiscreteTopology ℕ) → (NormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) → (NormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1))))
  have h52 : NormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := propLogic75 (DiscreteTopology ℕ) (NormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (NormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h55 (fact3 branchAxiom1) (fact13 branchAxiom1)
  exact h52
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := by
  have h58 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h58
  have h57 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h58
    exact (inferInstance))
  have h59 : (((DiscreteTopology ℕ) → (CompletelyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (CompletelyNormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ ((DiscreteTopology ℕ) → (CompletelyNormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) → (CompletelyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)))) := by
    clear * - h57
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty ℕ := h57
    exact («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := X) (Y := Y) : ((DiscreteTopology ℕ) → (CompletelyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (CompletelyNormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ ((DiscreteTopology ℕ) → (CompletelyNormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) → (CompletelyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1))))
  have h56 : CompletelyNormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := propLogic76 (CompletelyNormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (CompletelyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (DiscreteTopology ℕ) h59 (fact3 branchAxiom1) (fact12 branchAxiom1)
  exact h56
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by exact TopologyByExample.NyikosBernsteinSpace.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
  have h63 : (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1
    let : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    exact («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h62 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := propLogic8 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h63 (fact30 branchAxiom1)
  exact h62
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
  have h64 : (PerfectlyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1
    let : PerfectlyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    exact («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h61 : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h64 (fact31 branchAxiom1)
  exact h61
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
  have h66 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h66
  have h65 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h66
    exact (inferInstance))
  have h67 : (((PerfectlyNormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) → (PerfectlyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)))) := by
    clear * - h65
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty ℕ := h65
    exact («conditional_rule.product-perfectly-normal-first-factor» (X := X) (Y := Y) : ((PerfectlyNormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) → (PerfectlyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1))))
  have h60 : ¬(PerfectlyNormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := propLogic21 (PerfectlyNormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (PerfectlyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h67 (fact32 branchAxiom1)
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
  have h70 : ¬(Subsingleton ℕ) := propLogic8 (Finite ℕ) (Subsingleton ℕ) h73 (fact34 branchAxiom1)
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
  have h69 : ¬(PreconnectedSpace ℕ) := propLogic11 (PreconnectedSpace ℕ) (DiscreteTopology ℕ) (Subsingleton ℕ) h74 (fact3 branchAxiom1) (fact35 branchAxiom1)
  exact h69
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
  have h75 : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := inferInstance
  have h77 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h77
  have h76 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h77
    exact (inferInstance))
  have h78 : ((PreconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (PreconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (PreconnectedSpace ℕ)) := by
    clear * - h75 h76
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h75
    let : Nonempty ℕ := h76
    exact («conditional_rule.product-connected» (X := X) (Y := Y) : (PreconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (PreconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (PreconnectedSpace ℕ))
  have h68 : ¬(PreconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := propLogic40 (PreconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (PreconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (PreconnectedSpace ℕ) h78 (fact36 branchAxiom1)
  exact h68
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace ℕ) := by
  have h81 : (TopologyByExample.PathPreconnectedSpace ℕ) → (PreconnectedSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : TopologyByExample.PathPreconnectedSpace ℕ := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace ℕ)
  have h80 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) := propLogic8 (PreconnectedSpace ℕ) (TopologyByExample.PathPreconnectedSpace ℕ) h81 (fact36 branchAxiom1)
  exact h80
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
  have h82 : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := inferInstance
  have h84 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h84
  have h83 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h84
    exact (inferInstance))
  have h85 : ((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (TopologyByExample.PathPreconnectedSpace ℕ)) := by
    clear * - h82 h83
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h82
    let : Nonempty ℕ := h83
    exact («conditional_rule.product-path-connected» (X := X) (Y := Y) : (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (TopologyByExample.PathPreconnectedSpace ℕ))
  have h79 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := propLogic40 (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace ℕ) h85 (fact38 branchAxiom1)
  exact h79
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
  have h87 : (TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) → (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := (TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)
    intro h1
    let : TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))
  have h86 : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := propLogic6 (TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) h87 (fact39 branchAxiom1)
  exact h86
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace ℕ := by
  have h90 : (DiscreteTopology ℕ) → (LocallyConnectedSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : DiscreteTopology ℕ := h1
    exact («conditional_rule.discrete-implies-locally-connected» (X := X) : LocallyConnectedSpace ℕ)
  have h89 : LocallyConnectedSpace ℕ := propLogic0 (DiscreteTopology ℕ) (LocallyConnectedSpace ℕ) h90 (fact3 branchAxiom1)
  exact h89
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := by
  have h91 : (LocallyConnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (LocallyConnectedSpace ℕ) → (LocallyConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    let : LocallyConnectedSpace ℕ := h2
    exact («conditional_rule.product-locally-connected.forward» (X := X) (Y := Y) : LocallyConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))
  have h88 : LocallyConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := propLogic2 (LocallyConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (LocallyConnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (LocallyConnectedSpace ℕ) h91 (fact41 branchAxiom1) (fact42 branchAxiom1)
  exact h88
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FullyT4Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
  have h96 : (TopologyByExample.FullyT4Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1
    let : TopologyByExample.FullyT4Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    exact («conditional_rule.fully-t4-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h95 : ¬(TopologyByExample.FullyT4Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h96 (fact31 branchAxiom1)
  exact h95
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
  have h97 : (DiscreteTopology (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (TopologyByExample.FullyT4Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1
    let : DiscreteTopology (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    exact («conditional_rule.discrete-implies-fully-t4» (X := X) : TopologyByExample.FullyT4Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h94 : ¬(DiscreteTopology (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := propLogic6 (DiscreteTopology (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h97 (fact45 branchAxiom1)
  exact h94
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
  have h98 : (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (DiscreteTopology (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h93 : ¬(LocallyPathConnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := propLogic30 (DiscreteTopology (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h98 (fact44 branchAxiom1) (fact46 branchAxiom1)
  exact h93
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
  have h99 : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := inferInstance
  have h101 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h101
  have h100 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h101
    exact (inferInstance))
  have h102 : ((LocallyPathConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (LocallyPathConnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (LocallyPathConnectedSpace ℕ)) := by
    clear * - h99 h100
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h99
    let : Nonempty ℕ := h100
    exact («conditional_rule.product-locally-path-connected» (X := X) (Y := Y) : (LocallyPathConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (LocallyPathConnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (LocallyPathConnectedSpace ℕ))
  have h92 : ¬(LocallyPathConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := propLogic46 (LocallyPathConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (LocallyPathConnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (LocallyPathConnectedSpace ℕ) h102 (fact47 branchAxiom1)
  exact h92
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
  have h104 : (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) → (LocallyPathConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := (TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))
  have h103 : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := propLogic6 (TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (LocallyPathConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) h104 (fact48 branchAxiom1)
  exact h103
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Subsingleton (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
  have h107 : (Subsingleton (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (DiscreteTopology (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1
    let : Subsingleton (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    exact («conditional_rule.subsingleton-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h106 : ¬(Subsingleton (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := propLogic8 (DiscreteTopology (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (Subsingleton (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h107 (fact46 branchAxiom1)
  exact h106
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
  have h108 : (((TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) → (Subsingleton (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∨ (Subsingleton ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    exact («conditional_rule.biconnected-product-has-subsingleton-factor» (X := X) (Y := Y) : ((TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) → (Subsingleton (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∨ (Subsingleton ℕ)))
  have h105 : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := propLogic77 (TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (Subsingleton (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (Subsingleton ℕ) h108 (fact50 branchAxiom1) (fact35 branchAxiom1)
  exact h105
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
  have h110 : (TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) → (TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := (TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)
    intro h1
    let : TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))
  have h109 : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := propLogic8 (TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) h110 (fact51 branchAxiom1)
  exact h109
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace ℕ) := by
  have h113 : (TopologyByExample.StronglyConnectedSpace ℕ) → (PreconnectedSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : TopologyByExample.StronglyConnectedSpace ℕ := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace ℕ)
  have h112 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) := propLogic8 (PreconnectedSpace ℕ) (TopologyByExample.StronglyConnectedSpace ℕ) h113 (fact36 branchAxiom1)
  exact h112
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
  have h114 : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := inferInstance
  have h116 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h116
  have h115 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h116
    exact (inferInstance))
  have h117 : ((TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (TopologyByExample.StronglyConnectedSpace ℕ)) := by
    clear * - h114 h115
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h114
    let : Nonempty ℕ := h115
    exact («conditional_rule.product-strongly-connected» (X := X) (Y := Y) : (TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (TopologyByExample.StronglyConnectedSpace ℕ))
  have h111 : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := propLogic40 (TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (TopologyByExample.StronglyConnectedSpace ℕ) h117 (fact53 branchAxiom1)
  exact h111
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Countable ℕ := by
  have h121 : Countable ℕ := inferInstance
  let : Countable ℕ := h121
  have h120 : Countable ℕ := (by
    let X := ℕ
    let h_countable := h121
    exact (inferInstance))
  exact h120
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace ℕ := by
  have h122 : (Countable ℕ) → (T1Space ℕ) → (TopologyByExample.TotallyPathDisconnectedSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1 h2
    let : Countable ℕ := h1
    let : T1Space ℕ := h2
    exact («conditional_rule.countable-t1-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace ℕ)
  have h119 : TopologyByExample.TotallyPathDisconnectedSpace ℕ := propLogic4 (Countable ℕ) (T1Space ℕ) (TopologyByExample.TotallyPathDisconnectedSpace ℕ) h122 (fact55 branchAxiom1) (fact9 branchAxiom1)
  exact h119
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := by
  have h123 : (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace ℕ) → (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    let : TopologyByExample.TotallyPathDisconnectedSpace ℕ := h2
    exact («conditional_rule.product-totally-path-disconnected.forward» (X := X) (Y := Y) : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))
  have h118 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)) := propLogic2 (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace ℕ) h123 (fact44 branchAxiom1) (fact56 branchAxiom1)
  exact h118
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
  have h126 : (PreconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (DiscreteTopology (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h125 : ¬(TotallyDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := propLogic32 (PreconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (DiscreteTopology (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h126 (fact58 branchAxiom1) (fact46 branchAxiom1)
  exact h125
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
  have h127 : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := inferInstance
  have h129 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h129
  have h128 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h129
    exact (inferInstance))
  have h130 : ((TotallyDisconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (TotallyDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (TotallyDisconnectedSpace ℕ)) := by
    clear * - h127 h128
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h127
    let : Nonempty ℕ := h128
    exact («conditional_rule.product-totally-disconnected» (X := X) (Y := Y) : (TotallyDisconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (TotallyDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (TotallyDisconnectedSpace ℕ))
  have h124 : ¬(TotallyDisconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := propLogic46 (TotallyDisconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (TotallyDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (TotallyDisconnectedSpace ℕ) h130 (fact59 branchAxiom1)
  exact h124
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
  have h133 : (TotallySeparatedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h132 : ¬(TotallySeparatedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := propLogic8 (TotallyDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h133 (fact59 branchAxiom1)
  exact h132
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
  have h134 : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := inferInstance
  have h136 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h136
  have h135 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h136
    exact (inferInstance))
  have h137 : ((TotallySeparatedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (TotallySeparatedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (TotallySeparatedSpace ℕ)) := by
    clear * - h134 h135
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h134
    let : Nonempty ℕ := h135
    exact («conditional_rule.product-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (TotallySeparatedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (TotallySeparatedSpace ℕ))
  have h131 : ¬(TotallySeparatedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := propLogic46 (TotallySeparatedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (TotallySeparatedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (TotallySeparatedSpace ℕ) h137 (fact61 branchAxiom1)
  exact h131
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
  have h140 : (LocallyConnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    let : ZeroDimensionalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h139 : ¬(ZeroDimensionalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := propLogic32 (LocallyConnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h140 (fact41 branchAxiom1) (fact32 branchAxiom1)
  exact h139
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
  have h141 : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := inferInstance
  have h143 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h143
  have h142 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h143
    exact (inferInstance))
  have h144 : ((ZeroDimensionalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (ZeroDimensionalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (ZeroDimensionalSpace ℕ)) := by
    clear * - h141 h142
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h141
    let : Nonempty ℕ := h142
    exact («conditional_rule.product-zero-dimensional» (X := X) (Y := Y) : (ZeroDimensionalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (ZeroDimensionalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (ZeroDimensionalSpace ℕ))
  have h138 : ¬(ZeroDimensionalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := propLogic46 (ZeroDimensionalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (ZeroDimensionalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (ZeroDimensionalSpace ℕ) h144 (fact63 branchAxiom1)
  exact h138
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
  have h147 : (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (T1Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1 h2
    let : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    let : T1Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h146 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := propLogic5 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h147 (fact1 branchAxiom1) (fact59 branchAxiom1)
  exact h146
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
  have h148 : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := inferInstance
  have h150 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h150
  have h149 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h150
    exact (inferInstance))
  have h151 : ((TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace ℕ)) := by
    clear * - h148 h149
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h148
    let : Nonempty ℕ := h149
    exact («conditional_rule.product-scattered» (X := X) (Y := Y) : (TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace ℕ))
  have h145 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := propLogic46 (TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (TopologyByExample.ScatteredSpace ℕ) h151 (fact65 branchAxiom1)
  exact h145
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
  have h154 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h154
  have h153 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h154
    exact (inferInstance))
  have h155 : (((DiscreteTopology ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) → (DiscreteTopology (TopologyByExample.NyikosBernsteinSpace branchAxiom1)))) := by
    clear * - h153
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty ℕ := h153
    exact («conditional_rule.product-discrete-first-factor» (X := X) (Y := Y) : ((DiscreteTopology ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) → (DiscreteTopology (TopologyByExample.NyikosBernsteinSpace branchAxiom1))))
  have h152 : ¬(DiscreteTopology ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := propLogic21 (DiscreteTopology ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (DiscreteTopology (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h155 (fact46 branchAxiom1)
  exact h152
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
  have h158 : (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h157 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := propLogic6 (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h158 (fact32 branchAxiom1)
  exact h157
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
  have h159 : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := inferInstance
  have h161 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h161
  have h160 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h161
    exact (inferInstance))
  have h162 : ((TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace ℕ)) := by
    clear * - h159 h160
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h159
    let : Nonempty ℕ := h160
    exact («conditional_rule.product-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace ℕ))
  have h156 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := propLogic46 (TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (TopologicalSpace.MetrizableSpace ℕ) h162 (fact68 branchAxiom1)
  exact h156
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
  have h165 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1))
  have h164 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) := propLogic6 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h165 (fact68 branchAxiom1)
  exact h164
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
  have h166 : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := inferInstance
  have h168 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h168
  have h167 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h168
    exact (inferInstance))
  have h169 : ((TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace ℕ)) := by
    clear * - h166 h167
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty (TopologyByExample.NyikosBernsteinSpace branchAxiom1) := h166
    let : Nonempty ℕ := h167
    exact («conditional_rule.product-completely-metrizable» (X := X) (Y := Y) : (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace ℕ))
  have h163 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := propLogic46 (TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) (TopologicalSpace.IsCompletelyMetrizableSpace ℕ) h169 (fact70 branchAxiom1)
  exact h163
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := by
  have h172 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h172
  have h171 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h172
    exact (inferInstance))
  have h173 : (((TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)))) := by
    clear * - h171
    let X : Type _ := TopologyByExample.NyikosBernsteinSpace branchAxiom1
    let Y : Type _ := ℕ
    let : Nonempty ℕ := h171
    exact («conditional_rule.product-countably-metacompact-first-factor» (X := X) (Y := Y) : ((TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1))))
  have h170 : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) := propLogic21 (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosBernsteinSpace branchAxiom1)) h173 (fact30 branchAxiom1)
  exact h170
end conditionalProof34
open conditionalProof34 in
theorem conditionalWitness34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T0Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ∧ (T1Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ∧ (T2Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ∧ (T25Space ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ∧ (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ∧ (RegularSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ∧ (CompletelyRegularSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ∧ (NormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ∧ (CompletelyNormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ (LocallyConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.NyikosBernsteinSpace branchAxiom1) × (ℕ)))) :=
  ⟨(fact6 branchAxiom1), (fact10 branchAxiom1), (fact11 branchAxiom1), (fact20 branchAxiom1), (fact24 branchAxiom1), (fact26 branchAxiom1), (fact27 branchAxiom1), (fact28 branchAxiom1), (fact29 branchAxiom1), (fact33 branchAxiom1), (fact37 branchAxiom1), (fact39 branchAxiom1), (fact40 branchAxiom1), (fact43 branchAxiom1), (fact48 branchAxiom1), (fact49 branchAxiom1), (fact51 branchAxiom1), (fact52 branchAxiom1), (fact54 branchAxiom1), (fact57 branchAxiom1), (fact60 branchAxiom1), (fact62 branchAxiom1), (fact64 branchAxiom1), (fact66 branchAxiom1), (fact67 branchAxiom1), (fact69 branchAxiom1), (fact71 branchAxiom1), (fact72 branchAxiom1)⟩

namespace conditionalProof70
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
  have h3 : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic1 (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h4 (fact0 branchAxiom1)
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
  have h2 : TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic1 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h6 (fact1 branchAxiom1)
  exact h2
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
  have h8 : (((TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    exact («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := X) : ((TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h7 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := propLogic12 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h8
  exact h7
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := by
  have h12 : ∃ x : (Icc (0 : ℝ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h11 : CompactSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := (by
    let X := Icc (0 : ℝ) 1
    let h_has_bot := h12
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
  exact h11
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (Topology.WithUpper (Icc (0 : ℝ) 1)) := by
  have h13 : T0Space (Topology.WithUpper (Icc (0 : ℝ) 1)) := (by
    let X := Icc (0 : ℝ) 1
    exact (inferInstance))
  exact h13
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1)) := by
  have h15 : ∃ x : (Icc (0 : ℝ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h16 : Nonempty (Icc (0 : ℝ) 1) := (by
    let X := Icc (0 : ℝ) 1
    let h_has_bot := h15
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℝ) 1) := h16
  have h14 : Nonempty (Topology.WithUpper (Icc (0 : ℝ) 1)) := (by
    let X := Icc (0 : ℝ) 1
    let h_has_bot := h15
    let h_nonempty := h16
    exact (inferInstance))
  have h17 : (CompactSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (T0Space (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
    clear * - h14
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    let : Nonempty (Topology.WithUpper (Icc (0 : ℝ) 1)) := h14
    intro h1 h2
    let : CompactSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := h1
    let : T0Space (Topology.WithUpper (Icc (0 : ℝ) 1)) := h2
    exact («conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := X) : TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1)))
  have h10 : TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1)) := propLogic3 (CompactSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) (T0Space (Topology.WithUpper (Icc (0 : ℝ) 1))) h17 (fact4 branchAxiom1) (fact5 branchAxiom1)
  exact h10
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h18 : (((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → False)) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    exact («conditional_rule.indiscrete-loop-blowup-not-t0» (X := X) : ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → False))
  have h9 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic13 (TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) (T0Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h18 (fact6 branchAxiom1)
  exact h9
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h19 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-t0» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h1 : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic68 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (T0Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h19 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact7 branchAxiom1)
  exact h1
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h22 : (T1Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    intro h1
    let : T1Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))
  have h21 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic8 (T0Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (T1Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h22 (fact7 branchAxiom1)
  exact h21
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h23 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T1Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (T1Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-t1» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T1Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (T1Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h20 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic68 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (T1Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h23 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact9 branchAxiom1)
  exact h20
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := TopologyByExample.RealRayArcs.locallyArcConnectedSpace (X := Set.Icc (0 : ℝ) 1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := by
  have h28 : (TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))
  have h27 : LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := propLogic0 (TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) h28 (fact11 branchAxiom1)
  exact h27
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
  have h29 : (((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    exact («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := X) : ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))))
  have h26 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := propLogic17 (TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) (LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h29 (fact6 branchAxiom1) (fact12 branchAxiom1)
  exact h26
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h31 : (((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → False)) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    exact («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := X) : ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → False))
  have h30 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic13 (TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h31 (fact6 branchAxiom1)
  exact h30
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h32 : (T2Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    intro h1 h2
    let : T2Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := h2
    exact («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))
  have h25 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic42 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (T2Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h32 (fact13 branchAxiom1) (fact14 branchAxiom1)
  exact h25
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h33 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T2Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (T2Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-t2» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T2Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (T2Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h24 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic68 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (T2Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h33 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact15 branchAxiom1)
  exact h24
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h36 : (T25Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T2Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    intro h1
    let : T25Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))
  have h35 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic8 (T2Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (T25Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h36 (fact15 branchAxiom1)
  exact h35
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h37 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T25Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (T25Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-urysohn» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (T25Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (T25Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h34 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic68 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (T25Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h37 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact17 branchAxiom1)
  exact h34
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h40 : (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T25Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))
  have h39 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic6 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (T25Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h40 (fact17 branchAxiom1)
  exact h39
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h41 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-functionally-hausdorff» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h38 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic69 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h41 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact19 branchAxiom1)
  exact h38
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := by
  have h46 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := (by
    let X := Icc (0 : ℝ) 1
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
  exact h46
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreirreducibleSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := by
  have h47 : (TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (PreirreducibleSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    intro h1
    let : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := h1
    exact («conditional_rule.hereditarily-connected-implies-hyperconnected» (X := X) : PreirreducibleSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))
  have h45 : PreirreducibleSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := propLogic0 (TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (PreirreducibleSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) h47 (fact21 branchAxiom1)
  exact h45
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
  have h52 : ¬WellFoundedGT (Icc (0 : ℝ) 1) := TopologyByExample.RightOrderSourceRepresentatives.interval_not_wellFoundedGT ℝ
  have h51 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := (by
    let X := Icc (0 : ℝ) 1
    let h_not_reverse_well_ordered := h52
    exact (TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered))
  exact h51
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
  have h53 : (DiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.ScatteredSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    intro h1
    let : DiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1)) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))
  have h50 : ¬(DiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1))) := propLogic6 (DiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1))) (TopologyByExample.ScatteredSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) h53 (fact23 branchAxiom1)
  exact h50
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Subsingleton (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
  have h54 : (Subsingleton (Topology.WithUpper (Icc (0 : ℝ) 1))) → (DiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    intro h1
    let : Subsingleton (Topology.WithUpper (Icc (0 : ℝ) 1)) := h1
    exact («conditional_rule.subsingleton-implies-discrete» (X := X) : DiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1)))
  have h49 : ¬(Subsingleton (Topology.WithUpper (Icc (0 : ℝ) 1))) := propLogic8 (DiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1))) (Subsingleton (Topology.WithUpper (Icc (0 : ℝ) 1))) h54 (fact24 branchAxiom1)
  exact h49
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
  have h55 : (IndiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1))) → (T0Space (Topology.WithUpper (Icc (0 : ℝ) 1))) → (Subsingleton (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    intro h1 h2
    let : IndiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1)) := h1
    let : T0Space (Topology.WithUpper (Icc (0 : ℝ) 1)) := h2
    exact («conditional_rule.indiscrete-t0-implies-subsingleton» (X := X) : Subsingleton (Topology.WithUpper (Icc (0 : ℝ) 1)))
  have h48 : ¬(IndiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1))) := propLogic7 (IndiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1))) (Subsingleton (Topology.WithUpper (Icc (0 : ℝ) 1))) (T0Space (Topology.WithUpper (Icc (0 : ℝ) 1))) h55 (fact5 branchAxiom1) (fact25 branchAxiom1)
  exact h48
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(RegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
  have h56 : (PreirreducibleSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (RegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (IndiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    intro h1 h2
    let : PreirreducibleSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := h1
    let : RegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := h2
    exact («conditional_rule.hyperconnected-regular-implies-indiscrete» (X := X) : IndiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1)))
  have h44 : ¬(RegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := propLogic32 (PreirreducibleSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (IndiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1))) (RegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) h56 (fact22 branchAxiom1) (fact26 branchAxiom1)
  exact h44
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h57 : (((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (RegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (RegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    exact («conditional_rule.indiscrete-loop-blowup-regular» (X := X) : ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (RegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (RegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))))
  have h43 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic23 (TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) (RegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h57 (fact6 branchAxiom1) (fact27 branchAxiom1)
  exact h43
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h58 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h42 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic68 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h58 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact28 branchAxiom1)
  exact h42
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := by
  have h64 : (PreirreducibleSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.StronglyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    intro h1
    let : PreirreducibleSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))
  have h63 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := propLogic0 (PreirreducibleSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (TopologyByExample.StronglyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) h64 (fact22 branchAxiom1)
  exact h63
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
  have h65 : (TopologyByExample.StronglyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (Subsingleton (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton (Topology.WithUpper (Icc (0 : ℝ) 1)))
  have h62 : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := propLogic11 (TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (TopologyByExample.StronglyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (Subsingleton (Topology.WithUpper (Icc (0 : ℝ) 1))) h65 (fact30 branchAxiom1) (fact25 branchAxiom1)
  exact h62
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyRegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
  have h66 : (CompletelyRegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (T0Space (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    intro h1 h2
    let : CompletelyRegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := h1
    let : T0Space (Topology.WithUpper (Icc (0 : ℝ) 1)) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))
  have h61 : ¬(CompletelyRegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := propLogic7 (CompletelyRegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (T0Space (Topology.WithUpper (Icc (0 : ℝ) 1))) h66 (fact5 branchAxiom1) (fact31 branchAxiom1)
  exact h61
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h67 : (((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (CompletelyRegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyRegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    exact («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := X) : ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (CompletelyRegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyRegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))))
  have h60 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic29 (CompletelyRegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) h67 (fact6 branchAxiom1) (fact32 branchAxiom1)
  exact h60
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h68 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-completely-regular» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h59 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic69 (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h68 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact33 branchAxiom1)
  exact h59
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h71 : (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h70 : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic0 (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h71 (fact35 branchAxiom1)
  exact h70
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := by
  have h75 : (TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (CompletelyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    intro h1
    let : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := h1
    exact («conditional_rule.hereditarily-connected-implies-completely-normal» (X := X) : CompletelyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))
  have h74 : CompletelyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := propLogic1 (CompletelyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) h75 (fact21 branchAxiom1)
  exact h74
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := by
  have h76 : (CompletelyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (NormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    intro h1
    let : CompletelyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))
  have h73 : NormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := propLogic0 (CompletelyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (NormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) h76 (fact37 branchAxiom1)
  exact h73
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
  have h77 : (((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (NormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (NormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    exact («conditional_rule.indiscrete-loop-blowup-normal» (X := X) : ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (NormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (NormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))))
  have h72 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := propLogic17 (TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) (NormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h77 (fact6 branchAxiom1) (fact38 branchAxiom1)
  exact h72
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h78 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h69 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic67 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h78 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact36 branchAxiom1) (fact39 branchAxiom1)
  exact h69
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
  have h81 : (((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (CompletelyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    exact («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := X) : ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (CompletelyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))))
  have h80 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := propLogic19 (CompletelyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) h81 (fact6 branchAxiom1) (fact37 branchAxiom1)
  exact h80
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h82 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-completely-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h79 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic70 (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h82 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact35 branchAxiom1) (fact41 branchAxiom1)
  exact h79
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UltraconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := by
  have h88 : (TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.UltraconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    intro h1
    let : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := h1
    exact («conditional_rule.hereditarily-connected-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))
  have h87 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := propLogic0 (TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (TopologyByExample.UltraconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) h88 (fact21 branchAxiom1)
  exact h87
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(R0Space (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
  have h89 : (TopologyByExample.UltraconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (R0Space (Topology.WithUpper (Icc (0 : ℝ) 1))) → (IndiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    intro h1 h2
    let : TopologyByExample.UltraconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := h1
    let : R0Space (Topology.WithUpper (Icc (0 : ℝ) 1)) := h2
    exact («conditional_rule.ultraconnected-r0-implies-indiscrete» (X := X) : IndiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1)))
  have h86 : ¬(R0Space (Topology.WithUpper (Icc (0 : ℝ) 1))) := propLogic30 (IndiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1))) (R0Space (Topology.WithUpper (Icc (0 : ℝ) 1))) (TopologyByExample.UltraconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) h89 (fact43 branchAxiom1) (fact26 branchAxiom1)
  exact h86
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
  have h90 : (PerfectlyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (R0Space (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    intro h1
    let : PerfectlyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := h1
    exact («conditional_rule.perfectly-normal-implies-r0» (X := X) : R0Space (Topology.WithUpper (Icc (0 : ℝ) 1)))
  have h85 : ¬(PerfectlyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := propLogic6 (PerfectlyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (R0Space (Topology.WithUpper (Icc (0 : ℝ) 1))) h90 (fact44 branchAxiom1)
  exact h85
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h91 : (((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (PerfectlyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PerfectlyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    exact («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := X) : ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (PerfectlyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PerfectlyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))))
  have h84 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic23 (TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) (PerfectlyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h91 (fact6 branchAxiom1) (fact45 branchAxiom1)
  exact h84
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h92 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-perfectly-normal» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h83 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic68 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h92 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact46 branchAxiom1)
  exact h83
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := TopologyByExample.RealRayArcs.arcConnectedSpace (X := Set.Icc (0 : ℝ) 1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := by
  have h97 : (TopologyByExample.ArcConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.PathPreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    intro h1
    let : TopologyByExample.ArcConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))
  have h96 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := propLogic0 (TopologyByExample.ArcConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (TopologyByExample.PathPreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) h97 (fact49 branchAxiom1)
  exact h96
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := by
  have h98 : (TopologyByExample.PathPreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (PreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))
  have h95 : PreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := propLogic1 (PreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (TopologyByExample.PathPreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) h98 (fact50 branchAxiom1)
  exact h95
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
  have h99 : (((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (PreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    exact («conditional_rule.indiscrete-loop-blowup-connected» (X := X) : ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (PreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))))
  have h94 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := propLogic19 (PreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) h99 (fact6 branchAxiom1) (fact51 branchAxiom1)
  exact h94
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h100 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h93 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic70 (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h100 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact48 branchAxiom1) (fact52 branchAxiom1)
  exact h93
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h103 : (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.connected-locally-path-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h102 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic4 (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h103 (fact48 branchAxiom1) (fact54 branchAxiom1)
  exact h102
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
  have h105 : (((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.PathPreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.PathPreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    exact («conditional_rule.indiscrete-loop-blowup-path-connected» (X := X) : ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.PathPreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.PathPreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))))
  have h104 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := propLogic17 (TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) (TopologyByExample.PathPreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h105 (fact6 branchAxiom1) (fact50 branchAxiom1)
  exact h104
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h106 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h101 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic67 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h106 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact55 branchAxiom1) (fact56 branchAxiom1)
  exact h101
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h109 : (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1 h2
    let : T2Space (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h108 : TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic49 (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) h109 (fact0 branchAxiom1) (fact55 branchAxiom1)
  exact h108
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
  have h111 : (((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.ArcConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.ArcConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    exact («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := X) : ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.ArcConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.ArcConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))))
  have h110 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := propLogic19 (TopologyByExample.ArcConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) h111 (fact6 branchAxiom1) (fact49 branchAxiom1)
  exact h110
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h112 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h107 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic70 (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h112 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact58 branchAxiom1) (fact59 branchAxiom1)
  exact h107
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := by
  have h115 : (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))
  have h114 : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := propLogic1 (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h115 (fact54 branchAxiom1)
  exact h114
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := by
  have h118 : (LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (LocallyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    intro h1
    let : LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))
  have h117 : LocallyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := propLogic1 (LocallyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) h118 (fact12 branchAxiom1)
  exact h117
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := by
  have h119 : (((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (LocallyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    exact («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := X) : ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (LocallyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)))))
  have h116 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := propLogic17 (TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) (LocallyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h119 (fact6 branchAxiom1) (fact62 branchAxiom1)
  exact h116
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h120 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-locally-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h113 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic67 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h120 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact61 branchAxiom1) (fact63 branchAxiom1)
  exact h113
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h122 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-locally-path-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h121 : LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic67 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h122 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact54 branchAxiom1) (fact13 branchAxiom1)
  exact h121
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h124 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-locally-arc-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h123 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic68 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h124 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact14 branchAxiom1)
  exact h123
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h128 : (((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → False)) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    exact («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := X) : ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → False))
  have h127 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic25 (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) h128 (fact6 branchAxiom1)
  exact h127
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h129 : (TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))
  have h126 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic8 (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h129 (fact67 branchAxiom1)
  exact h126
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h130 : Nontrivial (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  have h131 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * - h130
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    let : Nontrivial (TopologyByExample.NyikosArcSpace branchAxiom1) := h130
    exact («conditional_rule.wedge-not-biconnected-right» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h125 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic66 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h131 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact48 branchAxiom1) (fact52 branchAxiom1) (fact68 branchAxiom1)
  exact h125
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h133 : (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))
  have h132 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic8 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) h133 (fact69 branchAxiom1)
  exact h132
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h136 : (((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → False)) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    exact («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := X) : ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → False))
  have h135 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic13 (TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h136 (fact6 branchAxiom1)
  exact h135
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h137 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-strongly-connected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h134 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic68 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h137 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact71 branchAxiom1)
  exact h134
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h140 : (((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → False)) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    exact («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := X) : ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → False))
  have h139 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic13 (TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h140 (fact6 branchAxiom1)
  exact h139
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h141 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-totally-path-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h138 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic68 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h141 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact73 branchAxiom1)
  exact h138
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h144 : (TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    intro h1
    let : TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := h1
    exact («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))
  have h143 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic6 (TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h144 (fact73 branchAxiom1)
  exact h143
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h145 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-totally-disconnected» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h142 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic68 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h145 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact75 branchAxiom1)
  exact h142
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h148 : (TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T2Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))
  have h147 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic8 (T2Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h148 (fact15 branchAxiom1)
  exact h147
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h149 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-totally-separated» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h146 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic68 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h149 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact77 branchAxiom1)
  exact h146
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h152 : (((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → False)) := by
    clear * -
    let X : Type _ := Topology.WithUpper (Icc (0 : ℝ) 1)
    exact («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := X) : ((TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → False))
  have h151 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic13 (TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h152 (fact6 branchAxiom1)
  exact h151
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h153 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-zero-dimensional» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h150 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic68 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h153 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact79 branchAxiom1)
  exact h150
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h156 : (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    intro h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))
  have h155 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic6 (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (T0Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h156 (fact7 branchAxiom1)
  exact h155
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h157 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-scattered» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h154 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic68 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h157 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact81 branchAxiom1)
  exact h154
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h160 : (DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    intro h1
    let : DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := h1
    exact («conditional_rule.discrete-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))
  have h159 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic6 (DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h160 (fact79 branchAxiom1)
  exact h159
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h161 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) → (DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-discrete» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) → (DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h158 : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic69 (DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h161 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact83 branchAxiom1)
  exact h158
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h164 : (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))
  have h163 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic6 (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h164 (fact28 branchAxiom1)
  exact h163
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h165 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h162 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic68 (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) h165 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact85 branchAxiom1)
  exact h162
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
  have h168 : (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))
  have h167 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) := propLogic6 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) h168 (fact85 branchAxiom1)
  exact h167
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h169 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-completely-metrizable» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h166 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic69 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h169 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact87 branchAxiom1)
  exact h166
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by exact TopologyByExample.NyikosArcSpace.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := by
  have h171 : (((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosArcSpace branchAxiom1
    let Y : Type _ := TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))
    exact («conditional_rule.wedge-countably-metacompact» (X := X) (Y := Y) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) → (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))))
  have h170 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) := propLogic74 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) h171 (fact2 branchAxiom1) (fact3 branchAxiom1) (fact89 branchAxiom1)
  exact h170
end conditionalProof70
open conditionalProof70 in
theorem conditionalWitness70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))) :=
  ⟨(fact8 branchAxiom1), (fact10 branchAxiom1), (fact16 branchAxiom1), (fact18 branchAxiom1), (fact20 branchAxiom1), (fact29 branchAxiom1), (fact34 branchAxiom1), (fact40 branchAxiom1), (fact42 branchAxiom1), (fact47 branchAxiom1), (fact53 branchAxiom1), (fact57 branchAxiom1), (fact60 branchAxiom1), (fact64 branchAxiom1), (fact65 branchAxiom1), (fact66 branchAxiom1), (fact69 branchAxiom1), (fact70 branchAxiom1), (fact72 branchAxiom1), (fact74 branchAxiom1), (fact76 branchAxiom1), (fact78 branchAxiom1), (fact80 branchAxiom1), (fact82 branchAxiom1), (fact84 branchAxiom1), (fact86 branchAxiom1), (fact88 branchAxiom1), (fact90 branchAxiom1)⟩

end TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCovering07
