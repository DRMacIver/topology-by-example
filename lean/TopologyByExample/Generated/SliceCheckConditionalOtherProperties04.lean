/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public meta import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Generated.SliceCheckConditionalOtherPropertiesCore
public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.NyikosPart03
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.SuslinLine
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.TodorcevicStrongS
public import TopologyByExample.Spaces.TodorcevicStrongSResults
public import TopologyByExample.Spaces.UnitInterval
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
public import TopologyByExample.Theorems.CompactHausdorffExamples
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
public import TopologyByExample.Theorems.EventualBounds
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
# Conditional witness shard 04 for `other-properties`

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

namespace TopologyByExample.Generated.SliceCheckConditionalOtherProperties04
open TopologyByExample.Generated.SliceCheckConditionalOtherPropertiesCore

namespace conditionalProof30
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.ErdosNormExtension :=
  propLogic0 (T1Space TopologyByExample.ErdosNormExtension) (TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension) (fun _ ↦ («conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.ErdosNormExtension)) : T1Space TopologyByExample.ErdosNormExtension)) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space TopologyByExample.ErdosNormExtension :=
  propLogic0 (T0Space TopologyByExample.ErdosNormExtension) (T1Space TopologyByExample.ErdosNormExtension) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosNormExtension)) : T0Space TopologyByExample.ErdosNormExtension)) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic4 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.scattered-implies-t0» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t0» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (T0Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T0Space TopologyByExample.ErdosNormExtension) ∧ (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact2 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (T2Space unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (unitInterval)) : T2Space unitInterval)) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space unitInterval :=
  propLogic0 (T1Space unitInterval) (T2Space unitInterval) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (unitInterval)) : T1Space unitInterval)) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space unitInterval :=
  propLogic0 (T0Space unitInterval) (T1Space unitInterval) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (unitInterval)) : T0Space unitInterval)) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t0» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (T0Space (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (T0Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T0Space unitInterval))) (fact5 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic0 (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t1» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (T1Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T1Space TopologyByExample.ErdosNormExtension) ∧ (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact1 branchAxiom1) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t1» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (T1Space (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (T1Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T1Space unitInterval))) (fact13 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension := inferInstance
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension) (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) (fun _ ↦ («conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ErdosNormExtension)) : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension)) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.ErdosNormExtension :=
  propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) (T2Space TopologyByExample.ErdosNormExtension) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosNormExtension)) : T2Space TopologyByExample.ErdosNormExtension)) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (T2Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T2Space TopologyByExample.ErdosNormExtension) ∧ (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact17 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t2» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (T2Space (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (T2Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T2Space unitInterval))) (fact18 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) (RegularSpace TopologyByExample.ErdosNormExtension) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ErdosNormExtension)) : RegularSpace TopologyByExample.ErdosNormExtension)) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space TopologyByExample.ErdosNormExtension :=
  propLogic35 (RegularSpace TopologyByExample.ErdosNormExtension) (T0Space TopologyByExample.ErdosNormExtension) (T25Space TopologyByExample.ErdosNormExtension) (fun _ _ ↦ («conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ErdosNormExtension)) : T25Space TopologyByExample.ErdosNormExtension)) (fact2 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic5 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact11 branchAxiom1) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic35 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact4 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-urysohn» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (T25Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (T25Space TopologyByExample.ErdosNormExtension) ∧ (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact21 branchAxiom1) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SubmetrizableSpace unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (TopologyByExample.SubmetrizableSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-submetrizable» (X := (unitInterval)) : TopologyByExample.SubmetrizableSpace unitInterval)) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace unitInterval :=
  propLogic0 (TopologyByExample.FunctionallyHausdorffSpace unitInterval) (TopologyByExample.SubmetrizableSpace unitInterval) (fun _ ↦ («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (unitInterval)) : TopologyByExample.FunctionallyHausdorffSpace unitInterval)) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space unitInterval :=
  propLogic4 (TopologyByExample.FunctionallyHausdorffSpace unitInterval) (T25Space unitInterval) (fun _ ↦ («conditional_rule.functionally-hausdorff-implies-urysohn» (X := (unitInterval)) : T25Space unitInterval)) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-urysohn» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (T25Space (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (T25Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T25Space unitInterval))) (fact25 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-regular» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (RegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (RegularSpace TopologyByExample.ErdosNormExtension) ∧ (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact20 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (RegularSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (unitInterval)) : RegularSpace unitInterval)) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-regular» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (RegularSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (RegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (RegularSpace unitInterval))) (fact30 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) (ParacompactSpace TopologyByExample.ErdosNormExtension) (fun _ ↦ («conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ErdosNormExtension)) : ParacompactSpace TopologyByExample.ErdosNormExtension)) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic5 (NormalSpace TopologyByExample.ErdosNormExtension) (ParacompactSpace TopologyByExample.ErdosNormExtension) (T2Space TopologyByExample.ErdosNormExtension) (fun _ _ ↦ («conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ErdosNormExtension)) : NormalSpace TopologyByExample.ErdosNormExtension)) (fact33 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : R0Space TopologyByExample.ErdosNormExtension :=
  propLogic0 (R0Space TopologyByExample.ErdosNormExtension) (T1Space TopologyByExample.ErdosNormExtension) (fun _ ↦ («conditional_rule.t1-implies-r0» (X := (TopologyByExample.ErdosNormExtension)) : R0Space TopologyByExample.ErdosNormExtension)) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic5 (CompletelyRegularSpace TopologyByExample.ErdosNormExtension) (NormalSpace TopologyByExample.ErdosNormExtension) (R0Space TopologyByExample.ErdosNormExtension) (fun _ _ ↦ («conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.ErdosNormExtension)) : CompletelyRegularSpace TopologyByExample.ErdosNormExtension)) (fact34 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic0 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-regular» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (CompletelyRegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CompletelyRegularSpace TopologyByExample.ErdosNormExtension) ∧ (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact36 branchAxiom1) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace unitInterval :=
  propLogic4 (CompactSpace unitInterval) (WeaklyLocallyCompactSpace unitInterval) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)) : WeaklyLocallyCompactSpace unitInterval)) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace unitInterval :=
  propLogic5 (CompletelyRegularSpace unitInterval) (RegularSpace unitInterval) (WeaklyLocallyCompactSpace unitInterval) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)) : CompletelyRegularSpace unitInterval)) (fact31 branchAxiom1) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-regular» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (CompletelyRegularSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (CompletelyRegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (CompletelyRegularSpace unitInterval))) (fact39 branchAxiom1) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic4 (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-normal» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (NormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (NormalSpace TopologyByExample.ErdosNormExtension) ∧ (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact34 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h80 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h79 : CompletelyNormalSpace unitInterval := propLogic0 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) h80 (fact47 branchAxiom1)
    exact h79
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace unitInterval :=
  propLogic4 (CompletelyNormalSpace unitInterval) (NormalSpace unitInterval) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (unitInterval)) : NormalSpace unitInterval)) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-normal» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (NormalSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (NormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (NormalSpace unitInterval))) (fact46 branchAxiom1) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) (PerfectlyNormalSpace TopologyByExample.ErdosNormExtension) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ErdosNormExtension)) : PerfectlyNormalSpace TopologyByExample.ErdosNormExtension)) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.ErdosNormExtension) (PerfectlyNormalSpace TopologyByExample.ErdosNormExtension) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ErdosNormExtension)) : CompletelyNormalSpace TopologyByExample.ErdosNormExtension)) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (CompletelyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CompletelyNormalSpace TopologyByExample.ErdosNormExtension) ∧ (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact52 branchAxiom1) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-normal» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (CompletelyNormalSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (CompletelyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (CompletelyNormalSpace unitInterval))) (fact53 branchAxiom1) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by exact TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace _ _
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (PerfectlyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (PerfectlyNormalSpace TopologyByExample.ErdosNormExtension) ∧ (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (PerfectlyNormalSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (PerfectlyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (PerfectlyNormalSpace unitInterval))) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) :=
  have h101 : Nonempty TopologyByExample.ErdosNormExtension := inferInstance
  let : Nonempty TopologyByExample.ErdosNormExtension := h101
  have _h100 : Nonempty ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := inferInstance
  have _h102 : Nonempty unitInterval := inferInstance
  propLogic11 _ ((«conditional_rule.sum-not-connected» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : ((PreconnectedSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) → False)))
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) :=
  have h106 : Nonempty TopologyByExample.ErdosNormExtension := inferInstance
  let : Nonempty TopologyByExample.ErdosNormExtension := h106
  have _h105 : Nonempty ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := inferInstance
  have _h107 : Nonempty unitInterval := inferInstance
  propLogic11 _ ((«conditional_rule.sum-not-path-connected» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : ((TopologyByExample.PathPreconnectedSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) → False)))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SecondCountableTopology TopologyByExample.ErdosNormExtension := inferInstance
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 (SecondCountableTopology TopologyByExample.ErdosNormExtension) (TopologicalSpace.SeparableSpace TopologyByExample.ErdosNormExtension) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ErdosNormExtension)) : TopologicalSpace.SeparableSpace TopologyByExample.ErdosNormExtension)) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set TopologyByExample.ErdosNormExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 (∀ S : Set (Set TopologyByExample.ErdosNormExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.ErdosNormExtension) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ErdosNormExtension)) : ∀ S : Set (Set TopologyByExample.ErdosNormExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.ErdosNormExtension = Cardinal.continuum := TopologyByExample.ErdosNormExtension.cardinalityContinuum
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum) :=
  propLogic13 (Cardinal.mk TopologyByExample.ErdosNormExtension = Cardinal.continuum) (Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.ErdosNormExtension)) (h1 := h1) : ¬(Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable TopologyByExample.ErdosNormExtension) :=
  propLogic3 (Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum) (Countable TopologyByExample.ErdosNormExtension) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.ErdosNormExtension)) : Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum)) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.ErdosNormExtension) :=
  propLogic14 (Countable TopologyByExample.ErdosNormExtension) (∀ S : Set (Set TopologyByExample.ErdosNormExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (DiscreteTopology TopologyByExample.ErdosNormExtension) (fun h1 _ ↦ («conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.ErdosNormExtension)) (h1 := h1) : Countable TopologyByExample.ErdosNormExtension)) (fact64 branchAxiom1) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace TopologyByExample.ErdosNormExtension) :=
  propLogic15 (DiscreteTopology TopologyByExample.ErdosNormExtension) (LocallyConnectedSpace TopologyByExample.ErdosNormExtension) (TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension) (fun _ _ ↦ («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ErdosNormExtension)) : DiscreteTopology TopologyByExample.ErdosNormExtension)) (fact0 branchAxiom1) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-locally-connected» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (LocallyConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (LocallyConnectedSpace TopologyByExample.ErdosNormExtension) ∧ (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-locally-connected» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (LocallyConnectedSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (LocallyConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (LocallyConnectedSpace unitInterval))) (fact70 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 (TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension) (fun _ ↦ («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ErdosNormExtension)) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension)) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosNormExtension) :=
  propLogic17 (DiscreteTopology TopologyByExample.ErdosNormExtension) (LocallyPathConnectedSpace TopologyByExample.ErdosNormExtension) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ErdosNormExtension)) : DiscreteTopology TopologyByExample.ErdosNormExtension)) (fact72 branchAxiom1) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (LocallyPathConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (LocallyPathConnectedSpace TopologyByExample.ErdosNormExtension) ∧ (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-locally-path-connected» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (LocallyPathConnectedSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (LocallyPathConnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (LocallyPathConnectedSpace unitInterval))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace unitInterval :=
  propLogic4 (TopologyByExample.LocallyArcConnectedSpace unitInterval) (LocallyPathConnectedSpace unitInterval) (fun _ ↦ («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)) : LocallyPathConnectedSpace unitInterval)) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology unitInterval) :=
  propLogic34 (CompactSpace unitInterval) (DiscreteTopology unitInterval) (Finite unitInterval) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (unitInterval)) : Finite unitInterval)) (fact40 branchAxiom1) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic53 (DiscreteTopology unitInterval) (LocallyPathConnectedSpace unitInterval) (TopologyByExample.TotallyPathDisconnectedSpace unitInterval) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)) : DiscreteTopology unitInterval)) (fact77 branchAxiom1) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic18 (TotallyDisconnectedSpace unitInterval) (TopologyByExample.TotallyPathDisconnectedSpace unitInterval) (fun _ ↦ («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (unitInterval)) : TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (TotallyDisconnectedSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (TotallyDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TotallyDisconnectedSpace unitInterval))) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace TopologyByExample.ErdosNormExtension) := TopologyByExample.ErdosNormExtension.not_totallySeparatedSpace
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-totally-separated» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (TotallySeparatedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TotallySeparatedSpace TopologyByExample.ErdosNormExtension) ∧ (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-totally-separated» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (TotallySeparatedSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (TotallySeparatedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TotallySeparatedSpace unitInterval))) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) :=
  propLogic20 (T0Space TopologyByExample.ErdosNormExtension) (TotallySeparatedSpace TopologyByExample.ErdosNormExtension) (ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) (fun _ _ ↦ («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ErdosNormExtension)) : TotallySeparatedSpace TopologyByExample.ErdosNormExtension)) (fact2 branchAxiom1) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (ZeroDimensionalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) ∧ (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (ZeroDimensionalSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (ZeroDimensionalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (ZeroDimensionalSpace unitInterval))) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology TopologyByExample.ErdosNormExtension :=
  propLogic0 (FirstCountableTopology TopologyByExample.ErdosNormExtension) (SecondCountableTopology TopologyByExample.ErdosNormExtension) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ErdosNormExtension)) : FirstCountableTopology TopologyByExample.ErdosNormExtension)) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (FirstCountableTopology ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (FirstCountableTopology TopologyByExample.ErdosNormExtension) ∧ (FirstCountableTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact89 branchAxiom1) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology unitInterval :=
  propLogic0 (FirstCountableTopology unitInterval) (TopologicalSpace.MetrizableSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)) : FirstCountableTopology unitInterval)) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-first-countable» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (FirstCountableTopology (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (FirstCountableTopology ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (FirstCountableTopology unitInterval))) (fact91 branchAxiom1) (fact92 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic14 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact23 branchAxiom1) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic18 (SecondCountableTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact94 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-second-countable» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (SecondCountableTopology ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (SecondCountableTopology TopologyByExample.ErdosNormExtension) ∧ (SecondCountableTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact95 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-second-countable» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (SecondCountableTopology (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (SecondCountableTopology ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (SecondCountableTopology unitInterval))) (fact96 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (TopologicalSpace.SeparableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.ErdosNormExtension) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact63 branchAxiom1) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace unitInterval :=
  propLogic4 (CompactSpace unitInterval) (CountablyCompactSpace unitInterval) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (unitInterval)) : CountablyCompactSpace unitInterval)) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (TopologyByExample.SigmaLocallyFiniteBase unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)) : TopologyByExample.SigmaLocallyFiniteBase unitInterval)) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SecondCountableTopology unitInterval :=
  propLogic25 (CountablyCompactSpace unitInterval) (SecondCountableTopology unitInterval) (TopologyByExample.SigmaLocallyFiniteBase unitInterval) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)) : SecondCountableTopology unitInterval)) (fact100 branchAxiom1) (fact101 branchAxiom1)
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic4 (SecondCountableTopology unitInterval) (TopologicalSpace.SeparableSpace unitInterval) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (unitInterval)) : TopologicalSpace.SeparableSpace unitInterval)) (fact102 branchAxiom1)
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-separable» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (TopologicalSpace.SeparableSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (TopologicalSpace.SeparableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TopologicalSpace.SeparableSpace unitInterval))) (fact99 branchAxiom1) (fact103 branchAxiom1)
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic19 (LindelofSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact23 branchAxiom1) (fact105 branchAxiom1)
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-lindelof» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (LindelofSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (LindelofSpace TopologyByExample.ErdosNormExtension) ∧ (LindelofSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact106 branchAxiom1)
@[nolint unusedArguments]
theorem fact108 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-lindelof» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (LindelofSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (LindelofSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (LindelofSpace unitInterval))) (fact107 branchAxiom1)
@[nolint unusedArguments]
theorem fact109 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic18 (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact110 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact109 branchAxiom1)
@[nolint unusedArguments]
theorem fact111 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-metrizable» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (TopologicalSpace.MetrizableSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (TopologicalSpace.MetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TopologicalSpace.MetrizableSpace unitInterval))) (fact110 branchAxiom1)
@[nolint unusedArguments]
theorem fact112 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace TopologyByExample.ErdosNormExtension) :=
  propLogic21 (NormalSpace TopologyByExample.ErdosNormExtension) (SigmaCompactSpace TopologyByExample.ErdosNormExtension) (T2Space TopologyByExample.ErdosNormExtension) (TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension) (ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) (fun _ _ _ _ ↦ («conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.ErdosNormExtension)) : ZeroDimensionalSpace TopologyByExample.ErdosNormExtension)) (fact34 branchAxiom1) (fact17 branchAxiom1) (fact0 branchAxiom1) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact113 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace TopologyByExample.ErdosNormExtension) :=
  propLogic18 (CompactSpace TopologyByExample.ErdosNormExtension) (SigmaCompactSpace TopologyByExample.ErdosNormExtension) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ErdosNormExtension)) : SigmaCompactSpace TopologyByExample.ErdosNormExtension)) (fact112 branchAxiom1)
@[nolint unusedArguments]
theorem fact114 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (CompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CompactSpace TopologyByExample.ErdosNormExtension) ∧ (CompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact113 branchAxiom1)
@[nolint unusedArguments]
theorem fact115 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-compact» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (CompactSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (CompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (CompactSpace unitInterval))) (fact114 branchAxiom1)
@[nolint unusedArguments]
theorem fact116 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (SigmaCompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (SigmaCompactSpace TopologyByExample.ErdosNormExtension) ∧ (SigmaCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact112 branchAxiom1)
@[nolint unusedArguments]
theorem fact117 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-sigma-compact» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (SigmaCompactSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (SigmaCompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (SigmaCompactSpace unitInterval))) (fact116 branchAxiom1)
@[nolint unusedArguments]
theorem fact118 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LindelofSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 (LindelofSpace TopologyByExample.ErdosNormExtension) (SecondCountableTopology TopologyByExample.ErdosNormExtension) (fun _ ↦ («conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ErdosNormExtension)) : LindelofSpace TopologyByExample.ErdosNormExtension)) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact119 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace TopologyByExample.ErdosNormExtension) :=
  propLogic17 (CompactSpace TopologyByExample.ErdosNormExtension) (CountablyCompactSpace TopologyByExample.ErdosNormExtension) (LindelofSpace TopologyByExample.ErdosNormExtension) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.ErdosNormExtension)) : CompactSpace TopologyByExample.ErdosNormExtension)) (fact118 branchAxiom1) (fact113 branchAxiom1)
@[nolint unusedArguments]
theorem fact120 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-countably-compact» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (CountablyCompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (CountablyCompactSpace TopologyByExample.ErdosNormExtension) ∧ (CountablyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact119 branchAxiom1)
@[nolint unusedArguments]
theorem fact121 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-countably-compact» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (CountablyCompactSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (CountablyCompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (CountablyCompactSpace unitInterval))) (fact120 branchAxiom1)
@[nolint unusedArguments]
theorem fact122 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace TopologyByExample.ErdosNormExtension) :=
  propLogic14 (CompactSpace TopologyByExample.ErdosNormExtension) (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension) (SeqCompactSpace TopologyByExample.ErdosNormExtension) (fun _ _ ↦ («conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.ErdosNormExtension)) : CompactSpace TopologyByExample.ErdosNormExtension)) (fact16 branchAxiom1) (fact113 branchAxiom1)
@[nolint unusedArguments]
theorem fact123 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (SeqCompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (SeqCompactSpace TopologyByExample.ErdosNormExtension) ∧ (SeqCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact122 branchAxiom1)
@[nolint unusedArguments]
theorem fact124 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (SeqCompactSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (SeqCompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (SeqCompactSpace unitInterval))) (fact123 branchAxiom1)
@[nolint unusedArguments]
theorem fact125 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(WeaklyLocallyCompactSpace TopologyByExample.ErdosNormExtension) :=
  propLogic22 (T2Space TopologyByExample.ErdosNormExtension) (TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension) (WeaklyLocallyCompactSpace TopologyByExample.ErdosNormExtension) (ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ErdosNormExtension)) : ZeroDimensionalSpace TopologyByExample.ErdosNormExtension)) (fact17 branchAxiom1) (fact0 branchAxiom1) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact126 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : (WeaklyLocallyCompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ↔ (WeaklyLocallyCompactSpace TopologyByExample.ErdosNormExtension) ∧ (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact125 branchAxiom1)
@[nolint unusedArguments]
theorem fact127 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(WeaklyLocallyCompactSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-weakly-locally-compact» (X := ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (Y := (unitInterval)) : (WeaklyLocallyCompactSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ↔ (WeaklyLocallyCompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (WeaklyLocallyCompactSpace unitInterval))) (fact126 branchAxiom1)
end conditionalProof30
open conditionalProof30 in
theorem conditionalWitness30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T0Space (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ∧ (T1Space (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ∧ (T2Space (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ∧ (T25Space (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ∧ (RegularSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ∧ (CompletelyRegularSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ∧ (NormalSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ∧ (CompletelyNormalSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ∧ (¬(PerfectlyNormalSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)))) ∧ (¬(LocallyConnectedSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)))) ∧ (¬(LocallyPathConnectedSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)))) ∧ (FirstCountableTopology (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)))) ∧ (TopologicalSpace.SeparableSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval))) ∧ (¬(LindelofSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)))) ∧ (¬(CompactSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)))) ∧ (¬(CountablyCompactSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)))) ∧ (¬(SeqCompactSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)))) ∧ (¬(WeaklyLocallyCompactSpace (((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) ⊕ (unitInterval)))) :=
  ⟨(fact10 branchAxiom1), (fact14 branchAxiom1), (fact19 branchAxiom1), (fact29 branchAxiom1), (fact32 branchAxiom1), (fact43 branchAxiom1), (fact50 branchAxiom1), (fact54 branchAxiom1), (fact59 branchAxiom1), (fact60 branchAxiom1), (fact61 branchAxiom1), (fact71 branchAxiom1), (fact75 branchAxiom1), (fact82 branchAxiom1), (fact85 branchAxiom1), (fact88 branchAxiom1), (fact93 branchAxiom1), (fact97 branchAxiom1), (fact104 branchAxiom1), (fact108 branchAxiom1), (fact111 branchAxiom1), (fact115 branchAxiom1), (fact117 branchAxiom1), (fact121 branchAxiom1), (fact124 branchAxiom1), (fact127 branchAxiom1)⟩

namespace conditionalProof33
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h5 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h5
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h5
    exact (not_subsingleton X))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic30 (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)) : Subsingleton (WithTopology Bool ⊤))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T0Space ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-t0» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (T0Space ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (T0Space (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (T0Space (WithTopology Bool ⊤)))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic3 (T0Space (WithTopology Bool ⊤)) (T1Space (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)) : T0Space (WithTopology Bool ⊤))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T1Space ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-t1» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (T1Space ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (T1Space (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (T1Space (WithTopology Bool ⊤)))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)) : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Countable (WithTopology Bool ⊤) := inferInstance
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic58 (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) (Countable (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)) : Subsingleton (WithTopology Bool ⊤))) (fact7 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic53 (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) (T2Space (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)) : TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤))) (fact6 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T2Space ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (T2Space ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (T2Space (WithTopology Bool ⊤)))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic3 (T2Space (WithTopology Bool ⊤)) (T25Space (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)) : T2Space (WithTopology Bool ⊤))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T25Space ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-urysohn» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (T25Space ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (T25Space (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (T25Space (WithTopology Bool ⊤)))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder := by exact ⟨inferInstance, inferInstance⟩
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1) := by
  first
  | infer_instance
  |
    have h27 : (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) → (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinLine.Space branchAxiom1
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1))
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1))
    have h26 : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1) := propLogic4 (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) h27 (fact13 branchAxiom1)
    exact h26
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic5 (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact14 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic4 (IndiscreteTopology (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)) : ZeroDimensionalSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 (CompletelyRegularSpace (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)) : CompletelyRegularSpace (WithTopology Bool ⊤))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (WithTopology Bool ⊤) :=
  propLogic4 (CompletelyRegularSpace (WithTopology Bool ⊤)) (RegularSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)) : RegularSpace (WithTopology Bool ⊤))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (RegularSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (RegularSpace (WithTopology Bool ⊤)))) (fact16 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic5 (CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact16 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (CompletelyRegularSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (CompletelyRegularSpace (WithTopology Bool ⊤)))) (fact21 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic4 (CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)) : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 (NormalSpace (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)) : NormalSpace (WithTopology Bool ⊤))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (NormalSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (NormalSpace (WithTopology Bool ⊤)))) (fact25 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 (IndiscreteTopology (WithTopology Bool ⊤)) (PerfectlyNormalSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)) : PerfectlyNormalSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic0 (CompletelyNormalSpace (WithTopology Bool ⊤)) (PerfectlyNormalSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)) : CompletelyNormalSpace (WithTopology Bool ⊤))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (CompletelyNormalSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (CompletelyNormalSpace (WithTopology Bool ⊤)))) (fact24 branchAxiom1) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (PerfectlyNormalSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (PerfectlyNormalSpace (WithTopology Bool ⊤)))) (fact23 branchAxiom1) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PreconnectedSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  have _h59 : Nonempty (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
  have h61 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h61
  have _h60 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h61
    exact (inferInstance))
  propLogic11 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : ((PreconnectedSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) → False)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  have _h64 : Nonempty (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
  have h66 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h66
  have _h65 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h66
    exact (inferInstance))
  propLogic11 _ ((«conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : ((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) → False)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := by
  first
  | infer_instance
  |
    have h70 : (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) → (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinLine.Space branchAxiom1
      intro h1 h2
      let : PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))
    have h69 : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := propLogic35 (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) (LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) h70 (fact13 branchAxiom1) (fact35 branchAxiom1)
    exact h69
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 (IndiscreteTopology (WithTopology Bool ⊤)) (LocallyPathConnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)) : LocallyPathConnectedSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 (LocallyConnectedSpace (WithTopology Bool ⊤)) (LocallyPathConnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)) : LocallyConnectedSpace (WithTopology Bool ⊤))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-locally-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (LocallyConnectedSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (LocallyConnectedSpace (WithTopology Bool ⊤)))) (fact36 branchAxiom1) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by exact TopologyByExample.SuslinLine.not_compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (Finite (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 (Finite (TopologyByExample.SuslinLine.Space branchAxiom1)) (Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : Finite (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic19 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact40 branchAxiom1) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic55 (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact35 branchAxiom1) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (LocallyPathConnectedSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (LocallyPathConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (LocallyPathConnectedSpace (WithTopology Bool ⊤)))) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 (PreconnectedSpace (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)) : PreconnectedSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic64 (DiscreteTopology (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)) : Subsingleton (WithTopology Bool ⊤))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic30 (PreconnectedSpace (WithTopology Bool ⊤)) (DiscreteTopology (WithTopology Bool ⊤)) (TotallyDisconnectedSpace (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)) : DiscreteTopology (WithTopology Bool ⊤))) (fact47 branchAxiom1) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (TotallyDisconnectedSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (TotallyDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (TotallyDisconnectedSpace (WithTopology Bool ⊤)))) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic3 (T2Space (WithTopology Bool ⊤)) (TotallySeparatedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)) : T2Space (WithTopology Bool ⊤))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-totally-separated» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (TotallySeparatedSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (TotallySeparatedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (TotallySeparatedSpace (WithTopology Bool ⊤)))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(IndiscreteTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (IndiscreteTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (IndiscreteTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : IndiscreteTopology (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact35 branchAxiom1) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (ZeroDimensionalSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (ZeroDimensionalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (ZeroDimensionalSpace (WithTopology Bool ⊤)))) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic56 (FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact15 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic0 (FirstCountableTopology (WithTopology Bool ⊤)) (SecondCountableTopology (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)) : FirstCountableTopology (WithTopology Bool ⊤))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (FirstCountableTopology ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (FirstCountableTopology (WithTopology Bool ⊤)))) (fact56 branchAxiom1) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by exact TopologyByExample.SuslinLine.not_separableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic18 (SecondCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-second-countable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (SecondCountableTopology ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (SecondCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (SecondCountableTopology (WithTopology Bool ⊤)))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (TopologicalSpace.SeparableSpace (WithTopology Bool ⊤)))) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (WithTopology Bool ⊤) :=
  propLogic0 (LindelofSpace (WithTopology Bool ⊤)) (SecondCountableTopology (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.second-countable-implies-lindelof» (X := (WithTopology Bool ⊤)) : LindelofSpace (WithTopology Bool ⊤))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-lindelof» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (LindelofSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (LindelofSpace (WithTopology Bool ⊤)))) (fact65 branchAxiom1) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic18 (TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) (T2Space (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)) : T2Space (WithTopology Bool ⊤))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)))) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (CompactSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (CompactSpace (WithTopology Bool ⊤)))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 (CompactSpace (WithTopology Bool ⊤)) (SigmaCompactSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (WithTopology Bool ⊤)) : SigmaCompactSpace (WithTopology Bool ⊤))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (SigmaCompactSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (SigmaCompactSpace (WithTopology Bool ⊤)))) (fact64 branchAxiom1) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic17 (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact65 branchAxiom1) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CountablyCompactSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-countably-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (CountablyCompactSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (CountablyCompactSpace (WithTopology Bool ⊤)))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SeqCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 (CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (SeqCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SeqCompactSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (SeqCompactSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (SeqCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (SeqCompactSpace (WithTopology Bool ⊤)))) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 (CompactSpace (WithTopology Bool ⊤)) (WeaklyLocallyCompactSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)) : WeaklyLocallyCompactSpace (WithTopology Bool ⊤))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (WeaklyLocallyCompactSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (WeaklyLocallyCompactSpace (WithTopology Bool ⊤)))) (fact15 branchAxiom1) (fact78 branchAxiom1)
end conditionalProof33
open conditionalProof33 in
theorem conditionalWitness33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (¬(T0Space ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(T1Space ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(T2Space ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(T25Space ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (RegularSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (CompletelyRegularSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (NormalSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (CompletelyNormalSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (PerfectlyNormalSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (LocallyConnectedSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (FirstCountableTopology ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (LindelofSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(CompactSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (SigmaCompactSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (WeaklyLocallyCompactSpace ((TopologyByExample.SuslinLine.Space branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  ⟨(fact3 branchAxiom1), (fact5 branchAxiom1), (fact10 branchAxiom1), (fact12 branchAxiom1), (fact20 branchAxiom1), (fact22 branchAxiom1), (fact28 branchAxiom1), (fact31 branchAxiom1), (fact32 branchAxiom1), (fact33 branchAxiom1), (fact34 branchAxiom1), (fact39 branchAxiom1), (fact46 branchAxiom1), (fact50 branchAxiom1), (fact52 branchAxiom1), (fact55 branchAxiom1), (fact59 branchAxiom1), (fact62 branchAxiom1), (fact63 branchAxiom1), (fact67 branchAxiom1), (fact69 branchAxiom1), (fact70 branchAxiom1), (fact73 branchAxiom1), (fact75 branchAxiom1), (fact77 branchAxiom1), (fact79 branchAxiom1)⟩

namespace conditionalProof40
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h5 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h5
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h5
    exact (not_subsingleton X))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic30 (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)) : Subsingleton (WithTopology Bool ⊤))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(T0Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-t0» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (T0Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (T0Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (T0Space (WithTopology Bool ⊤)))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic3 (T0Space (WithTopology Bool ⊤)) (T1Space (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)) : T0Space (WithTopology Bool ⊤))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(T1Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-t1» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (T1Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (T1Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (T1Space (WithTopology Bool ⊤)))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)) : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Countable (WithTopology Bool ⊤) := inferInstance
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic58 (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) (Countable (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)) : Subsingleton (WithTopology Bool ⊤))) (fact7 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic53 (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) (T2Space (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)) : TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤))) (fact6 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(T2Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (T2Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (T2Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (T2Space (WithTopology Bool ⊤)))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic3 (T2Space (WithTopology Bool ⊤)) (T25Space (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)) : T2Space (WithTopology Bool ⊤))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(T25Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (T25Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (T25Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (T25Space (WithTopology Bool ⊤)))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace := by let := TopologyByExample.TodorcevicStrongSSpace.locallyCompactSpace branchAxiom1; infer_instance
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : RegularSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic5 (RegularSpace TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)) : RegularSpace TopologyByExample.TodorcevicStrongSSpace)) (fact13 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic4 (RegularSpace TopologyByExample.TodorcevicStrongSSpace) (RegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ ↦ («conditional_rule.uniform-cone-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)) : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic4 (IndiscreteTopology (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)) : ZeroDimensionalSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 (CompletelyRegularSpace (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)) : CompletelyRegularSpace (WithTopology Bool ⊤))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : RegularSpace (WithTopology Bool ⊤) :=
  propLogic4 (CompletelyRegularSpace (WithTopology Bool ⊤)) (RegularSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)) : RegularSpace (WithTopology Bool ⊤))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : RegularSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-regular» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (RegularSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (RegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (RegularSpace (WithTopology Bool ⊤)))) (fact16 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.zeroDimensionalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace) (ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)) : CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace)) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic26 _ _ ((«conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace) → (CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ ((CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-regular» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (CompletelyRegularSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (CompletelyRegularSpace (WithTopology Bool ⊤)))) (fact23 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace)) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic4 (CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (NormalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)) : NormalSpace TopologyByExample.TodorcevicStrongSSpace)) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.CountablyParacompactSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (TopologyByExample.CountablyParacompactSpace TopologyByExample.TodorcevicStrongSSpace) (PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.CountablyParacompactSpace TopologyByExample.TodorcevicStrongSSpace)) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic28 _ _ _ ((«conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((NormalSpace TopologyByExample.TodorcevicStrongSSpace) → (TopologyByExample.CountablyParacompactSpace TopologyByExample.TodorcevicStrongSSpace) → (NormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))))) (fact27 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)) : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 (NormalSpace (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)) : NormalSpace (WithTopology Bool ⊤))) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (NormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (NormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (NormalSpace (WithTopology Bool ⊤)))) (fact29 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 (IndiscreteTopology (WithTopology Bool ⊤)) (PerfectlyNormalSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)) : PerfectlyNormalSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic0 (CompletelyNormalSpace (WithTopology Bool ⊤)) (PerfectlyNormalSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)) : CompletelyNormalSpace (WithTopology Bool ⊤))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (CompletelyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (CompletelyNormalSpace (WithTopology Bool ⊤)))) (fact34 branchAxiom1) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (PerfectlyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (PerfectlyNormalSpace (WithTopology Bool ⊤)))) (fact33 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) :=
  have _h69 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) := inferInstance
  have h71 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h71
  have _h70 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h71
    exact (inferInstance))
  propLogic11 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : ((PreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) → False)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) :=
  have _h74 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) := inferInstance
  have h76 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h76
  have _h75 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h76
    exact (inferInstance))
  propLogic11 _ ((«conditional_rule.sum-not-path-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : ((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) → False)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.scatteredSpace
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (T1Space TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicStrongSSpace)) : T1Space TopologyByExample.TodorcevicStrongSSpace)) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TotallyDisconnectedSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic36 (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace) (T1Space TopologyByExample.TodorcevicStrongSSpace) (TotallyDisconnectedSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TotallyDisconnectedSpace TopologyByExample.TodorcevicStrongSSpace)) (fact41 branchAxiom1) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_fullyT4Space branchAxiom1
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic18 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace)) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic15 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (LocallyConnectedSpace TopologyByExample.TodorcevicStrongSSpace) (TotallyDisconnectedSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace)) : DiscreteTopology TopologyByExample.TodorcevicStrongSSpace)) (fact43 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (LocallyConnectedSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-locally-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (LocallyConnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (LocallyConnectedSpace (WithTopology Bool ⊤)))) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic15 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace)) : DiscreteTopology TopologyByExample.TodorcevicStrongSSpace)) (fact41 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic17 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TodorcevicStrongSSpace) (LocallyPathConnectedSpace TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TodorcevicStrongSSpace)) (fact13 branchAxiom1) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (LocallyPathConnectedSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (LocallyPathConnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (LocallyPathConnectedSpace (WithTopology Bool ⊤)))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 (PreconnectedSpace (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)) : PreconnectedSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic64 (DiscreteTopology (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)) : Subsingleton (WithTopology Bool ⊤))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic30 (PreconnectedSpace (WithTopology Bool ⊤)) (DiscreteTopology (WithTopology Bool ⊤)) (TotallyDisconnectedSpace (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)) : DiscreteTopology (WithTopology Bool ⊤))) (fact53 branchAxiom1) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (TotallyDisconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (TotallyDisconnectedSpace (WithTopology Bool ⊤)))) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic3 (T2Space (WithTopology Bool ⊤)) (TotallySeparatedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)) : T2Space (WithTopology Bool ⊤))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TotallySeparatedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-totally-separated» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (TotallySeparatedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (TotallySeparatedSpace (WithTopology Bool ⊤)))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic23 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))))))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic0 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_lindelofSpace
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic3 (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) (SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)) : LindelofSpace TopologyByExample.TodorcevicStrongSSpace)) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace)))) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(IndiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic18 (IndiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) : SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (IndiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) : IndiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact60 branchAxiom1) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (ZeroDimensionalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (ZeroDimensionalSpace (WithTopology Bool ⊤)))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.firstCountableTopology
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic0 (FirstCountableTopology (WithTopology Bool ⊤)) (SecondCountableTopology (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)) : FirstCountableTopology (WithTopology Bool ⊤))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (FirstCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (FirstCountableTopology (WithTopology Bool ⊤)))) (fact68 branchAxiom1) (fact70 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (SecondCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (SecondCountableTopology (WithTopology Bool ⊤)))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.separableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-separable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) :=
  propLogic4 (SecondCountableTopology (WithTopology Bool ⊤)) (TopologicalSpace.SeparableSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (WithTopology Bool ⊤)) : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (TopologicalSpace.SeparableSpace (WithTopology Bool ⊤)))) (fact74 branchAxiom1) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic33 _ _ ((«conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (LindelofSpace TopologyByExample.TodorcevicStrongSSpace))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-lindelof» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (LindelofSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (LindelofSpace (WithTopology Bool ⊤)))) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic18 (TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) (T2Space (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)) : T2Space (WithTopology Bool ⊤))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)))) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_countable
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic37 (CompactSpace TopologyByExample.TodorcevicStrongSSpace) (Countable TopologyByExample.TodorcevicStrongSSpace) (FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : Countable TopologyByExample.TodorcevicStrongSSpace)) (fact13 branchAxiom1) (fact41 branchAxiom1) (fact67 branchAxiom1) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((CompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (CompactSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (CompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (CompactSpace (WithTopology Bool ⊤)))) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SigmaCompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic3 (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) (SigmaCompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)) : LindelofSpace TopologyByExample.TodorcevicStrongSSpace)) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic33 _ _ ((«conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (SigmaCompactSpace TopologyByExample.TodorcevicStrongSSpace))) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SigmaCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-sigma-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (SigmaCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (SigmaCompactSpace (WithTopology Bool ⊤)))) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_pseudocompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CountablyCompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic18 (CountablyCompactSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.PseudocompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.PseudocompactSpace TopologyByExample.TodorcevicStrongSSpace)) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic33 _ _ ((«conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (CountablyCompactSpace TopologyByExample.TodorcevicStrongSSpace))) (fact89 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CountablyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-countably-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (CountablyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (CountablyCompactSpace (WithTopology Bool ⊤)))) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SeqCompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic3 (CountablyCompactSpace TopologyByExample.TodorcevicStrongSSpace) (SeqCompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : CountablyCompactSpace TopologyByExample.TodorcevicStrongSSpace)) (fact89 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic33 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (SeqCompactSpace TopologyByExample.TodorcevicStrongSSpace))) (fact92 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SeqCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (SeqCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (SeqCompactSpace (WithTopology Bool ⊤)))) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic39 _ _ ((«conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((CompactSpace TopologyByExample.TodorcevicStrongSSpace) → (WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ ((WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (CompactSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (WithTopology Bool ⊤)) : (WeaklyLocallyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ↔ (WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (WeaklyLocallyCompactSpace (WithTopology Bool ⊤)))) (fact95 branchAxiom1)
end conditionalProof40
open conditionalProof40 in
theorem conditionalWitness40 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (¬(T0Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(T1Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(T2Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(T25Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)))) ∧ (RegularSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ∧ (CompletelyRegularSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ∧ (NormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ∧ (CompletelyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ∧ (PerfectlyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ∧ (¬(PreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)))) ∧ (FirstCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤))) ∧ (¬(LindelofSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(CompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(WeaklyLocallyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) ⊕ (WithTopology Bool ⊤)))) :=
  ⟨(fact3 branchAxiom1), (fact5 branchAxiom1), (fact10 branchAxiom1), (fact12 branchAxiom1), (fact20 branchAxiom1), (fact24 branchAxiom1), (fact32 branchAxiom1), (fact37 branchAxiom1), (fact38 branchAxiom1), (fact39 branchAxiom1), (fact40 branchAxiom1), (fact48 branchAxiom1), (fact52 branchAxiom1), (fact56 branchAxiom1), (fact58 branchAxiom1), (fact66 branchAxiom1), (fact71 branchAxiom1), (fact72 branchAxiom1), (fact76 branchAxiom1), (fact78 branchAxiom1), (fact80 branchAxiom1), (fact84 branchAxiom1), (fact87 branchAxiom1), (fact91 branchAxiom1), (fact94 branchAxiom1), (fact96 branchAxiom1)⟩

namespace conditionalProof42
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 (T1Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : T1Space (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 (T0Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (T1Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : T0Space (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder := by exact ⟨inferInstance, inferInstance⟩
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1) := by
  first
  | infer_instance
  |
    have h6 : (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) → (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinLine.Space branchAxiom1
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1))
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1))
    have h5 : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1) := propLogic4 (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) h6 (fact3 branchAxiom1)
    exact h5
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic5 (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact4 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic35 (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (T0Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (T25Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : T25Space (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact2 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic5 (CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact6 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic4 (CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by exact TopologyByExample.SuslinLine.not_compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (Finite (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 (Finite (TopologyByExample.SuslinLine.Space branchAxiom1)) (Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : Finite (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic19 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact0 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := by
  first
  | infer_instance
  |
    have h24 : (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) → (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinLine.Space branchAxiom1
      intro h1 h2
      let : PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))
    have h23 : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := propLogic35 (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) (LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) h24 (fact3 branchAxiom1) (fact12 branchAxiom1)
    exact h23
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic55 (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact12 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(IndiscreteTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (IndiscreteTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (IndiscreteTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : IndiscreteTopology (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact12 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic42 (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ZeroDimensionalSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact4 branchAxiom1) (fact5 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 (TotallyDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : TotallyDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic56 (FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact5 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by exact TopologyByExample.SuslinLine.not_separableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic18 (SecondCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic34 (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact27 branchAxiom1) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic17 (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact27 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SeqCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 (CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (SeqCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact29 branchAxiom1)
end conditionalProof42
open conditionalProof42 in
theorem conditionalWitness42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (T0Space (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (T1Space (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (T25Space (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (¬(SecondCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (¬(CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) ∧ (¬(CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (¬(SeqCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  ⟨(fact2 branchAxiom1), (fact1 branchAxiom1), (fact4 branchAxiom1), (fact7 branchAxiom1), (fact6 branchAxiom1), (fact8 branchAxiom1), (fact11 branchAxiom1), (fact10 branchAxiom1), (fact9 branchAxiom1), (fact12 branchAxiom1), (fact16 branchAxiom1), (fact17 branchAxiom1), (fact18 branchAxiom1), (fact21 branchAxiom1), (fact22 branchAxiom1), (fact20 branchAxiom1), (fact23 branchAxiom1), (fact25 branchAxiom1), (fact24 branchAxiom1), (fact27 branchAxiom1), (fact28 branchAxiom1), (fact13 branchAxiom1), (fact26 branchAxiom1), (fact29 branchAxiom1), (fact30 branchAxiom1), (fact5 branchAxiom1)⟩

namespace conditionalProof48
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 (T1Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : T1Space (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 (T0Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (T1Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : T0Space (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic26 _ _ ((«conditional_rule.uniform-cone-t0» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((T0Space (TopologyByExample.SuslinLine.Space branchAxiom1)) → (T0Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((T0Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) → (T0Space (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic26 _ _ ((«conditional_rule.uniform-cone-t1» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((T1Space (TopologyByExample.SuslinLine.Space branchAxiom1)) → (T1Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((T1Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) → (T1Space (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder := by exact ⟨inferInstance, inferInstance⟩
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1) := by
  first
  | infer_instance
  |
    have h11 : (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) → (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinLine.Space branchAxiom1
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1))
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1))
    have h10 : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1) := propLogic4 (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) h11 (fact5 branchAxiom1)
    exact h10
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic4 (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (T2Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : T2Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic5 (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact6 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic35 (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (T0Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (T25Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : T25Space (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact2 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic26 _ _ ((«conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((T25Space (TopologyByExample.SuslinLine.Space branchAxiom1)) → (T25Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((T25Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) → (T25Space (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic4 (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (RegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (fun _ ↦ («conditional_rule.uniform-cone-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic5 (CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact9 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic26 _ _ ((«conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) → (CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic4 (CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic28 _ _ _ ((«conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (NormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))))) (fact17 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ↔ (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic23 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))))))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic0 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := by
  first
  | infer_instance
  |
    have h43 : (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) → (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinLine.Space branchAxiom1
      intro h1 h2
      let : PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))
    have h42 : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := propLogic35 (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) (LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) h43 (fact5 branchAxiom1) (fact24 branchAxiom1)
    exact h42
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic4 (LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (fun _ ↦ («conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by exact TopologyByExample.SuslinLine.not_compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (Finite (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 (Finite (TopologyByExample.SuslinLine.Space branchAxiom1)) (Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : Finite (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic19 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact0 branchAxiom1) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic55 (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact24 branchAxiom1) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) → (LocallyPathConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by exact TopologyByExample.SuslinLine.not_separableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic34 (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact34 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic18 (DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) : TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) : DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact23 branchAxiom1) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic3 (TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) : TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic30 (LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) : LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact26 branchAxiom1) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic56 (FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact8 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ↔ (FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic18 (SecondCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) → (SecondCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic33 _ _ ((«conditional_rule.uniform-cone-separable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ↔ (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : (LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ↔ (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((CompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) → (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : (SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ↔ (SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic17 (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact34 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic33 _ _ ((«conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : (CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ↔ (CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SeqCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 (CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (SeqCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic33 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ↔ (SeqCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic39 _ _ ((«conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) → (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact27 branchAxiom1)
end conditionalProof48
open conditionalProof48 in
theorem conditionalWitness48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (T0Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (T1Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (T2Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (T25Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (RegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (NormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) :=
  ⟨(fact3 branchAxiom1), (fact4 branchAxiom1), (fact7 branchAxiom1), (fact11 branchAxiom1), (fact12 branchAxiom1), (fact14 branchAxiom1), (fact19 branchAxiom1), (fact21 branchAxiom1), (fact20 branchAxiom1), (fact23 branchAxiom1), (fact22 branchAxiom1), (fact26 branchAxiom1), (fact32 branchAxiom1), (fact39 branchAxiom1), (fact40 branchAxiom1), (fact41 branchAxiom1), (fact43 branchAxiom1), (fact45 branchAxiom1), (fact46 branchAxiom1), (fact47 branchAxiom1), (fact37 branchAxiom1), (fact48 branchAxiom1), (fact49 branchAxiom1), (fact51 branchAxiom1), (fact53 branchAxiom1), (fact54 branchAxiom1)⟩

end TopologyByExample.Generated.SliceCheckConditionalOtherProperties04
