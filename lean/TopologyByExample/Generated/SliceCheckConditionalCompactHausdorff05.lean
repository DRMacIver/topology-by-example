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
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompactHausdorffOstaszewski
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.TodorcevicStrongS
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
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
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
public import TopologyByExample.Theorems.EventualBounds
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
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

namespace conditionalProof4
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic30 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (CompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (CompactSpace TopologyByExample.FranklinCompact.Space))) (fact0 branchAxiom1) (fact1 branchAxiom1)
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
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic30 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (T2Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (T2Space TopologyByExample.FranklinCompact.Space))) (fact14 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic20 (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) (Finite TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space)) (fact15 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (Finite ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (Finite (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (Finite TopologyByExample.FranklinCompact.Space))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_separableSpace
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic75 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Countable ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic8 (Countable ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) : TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic2 (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic10 (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact23 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ≤ Cardinal.continuum :=
  propLogic11 (Cardinal.mk (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : Cardinal.mk (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ≤ Cardinal.continuum)) (fact0 branchAxiom1) (fact14 branchAxiom1) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum :=
  propLogic30 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (Cardinal.mk ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ↔ (Cardinal.mk (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum))) (fact25 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic2 (FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic2 (FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic0 (TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : HereditarilyLindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic3 (HereditarilyLindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : HereditarilyLindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact12 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 (∀ S : Set (Set (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : ∀ S : Set (Set (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic12 (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (∀ S : Set (Set (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-countably-tight-ccc-implies-weight-at-most-c» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (h4 := h4) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact0 branchAxiom1) (fact14 branchAxiom1) (fact30 branchAxiom1) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space :=
  propLogic13 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space)) (fact1 branchAxiom1) (fact15 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic30 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space))) (fact33 branchAxiom1) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic23 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space)) (fact1 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.separableSpace
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)) : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic30 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (∀ S : Set (Set ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) (fact32 branchAxiom1) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic8 (FirstCountableTopology TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(FirstCountableTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (FirstCountableTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (FirstCountableTopology TopologyByExample.FranklinCompact.Space))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(FrechetUrysohnSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (FrechetUrysohnSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SequentialSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic30 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (SequentialSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (SequentialSpace TopologyByExample.FranklinCompact.Space))) (fact29 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) (SequentialSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space)) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyTightSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic30 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.CountablyTightSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space))) (fact30 branchAxiom1) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic62 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) (fact47 branchAxiom1) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.RadialSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (TopologyByExample.RadialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space))) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic14 (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact29 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic4 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)) : SeqCompactSpace TopologyByExample.FranklinCompact.Space)) (fact1 branchAxiom1) (fact15 branchAxiom1) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic30 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (SeqCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (SeqCompactSpace TopologyByExample.FranklinCompact.Space))) (fact51 branchAxiom1) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space :=
  propLogic65 (Finite TopologyByExample.FranklinCompact.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space)) (fact53 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic76 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space) → (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) → (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space)))) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic18 (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : ¬(CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) :=
  propLogic18 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) : ¬(Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic45 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) → (TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ ((TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) → (TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space)))) (fact57 branchAxiom1) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic6 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PerfectlyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (PerfectlyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic20 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)) (fact15 branchAxiom1) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompletelyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (CompletelyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space))) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space))) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_locallyConnectedSpace
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic8 (DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic23 (PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact68 branchAxiom1) (fact70 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic24 (TopologyByExample.ScatteredSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact9 branchAxiom1) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic75 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.ScatteredSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space))) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic8 (SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic8 (IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic23 (PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact68 branchAxiom1) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic75 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (ZeroDimensionalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (ZeroDimensionalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space))) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic25 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) (TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space) (Finite TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space)) (fact1 branchAxiom1) (fact15 branchAxiom1) (fact18 branchAxiom1) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ExtremallyDisconnected TopologyByExample.FranklinCompact.Space) :=
  propLogic8 (ExtremallyDisconnected TopologyByExample.FranklinCompact.Space) (TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.FranklinCompact.Space)) : TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space)) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ExtremallyDisconnected ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (ExtremallyDisconnected ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (ExtremallyDisconnected (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (ExtremallyDisconnected TopologyByExample.FranklinCompact.Space))) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.FSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.FSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (TopologyByExample.FSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space))) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) := by
  have h135 : (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinCompact.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)
  have h134 : ¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) := propLogic6 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) h135 (fact60 branchAxiom1)
  exact h134
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(∃ o : LinearOrder ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder) :=
  propLogic7 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (CompactSpace TopologyByExample.FranklinCompact.Space) → (∃ o : LinearOrder (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1), @OrderTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) → (∃ o : LinearOrder ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ ((CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (CompactSpace TopologyByExample.FranklinCompact.Space) → (∃ o : LinearOrder ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder) → (∃ o : LinearOrder (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1), @OrderTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) _ o.toPreorder)) ∧ ((CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) → (CompactSpace TopologyByExample.FranklinCompact.Space) → (∃ o : LinearOrder ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder)))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.DyadicSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (TopologyByExample.DyadicSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic27 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space)) (fact39 branchAxiom1) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.EberleinCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (TopologyByExample.EberleinCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space))) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic8 (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) : FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.CorsonCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ↔ (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space))) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PreconnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  have _h148 : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
  have _h149 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic77 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((PreconnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) → False)))
end conditionalProof4
open conditionalProof4 in
theorem conditionalWitness4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (CompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (T2Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(Finite ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) :=
  ⟨(fact2 branchAxiom1), (fact16 branchAxiom1), (fact19 branchAxiom1), (fact22 branchAxiom1), (fact27 branchAxiom1), (fact35 branchAxiom1), (fact37 branchAxiom1), (fact21 branchAxiom1), (fact40 branchAxiom1), (fact43 branchAxiom1), (fact44 branchAxiom1), (fact46 branchAxiom1), (fact48 branchAxiom1), (fact50 branchAxiom1), (fact54 branchAxiom1), (fact56 branchAxiom1), (fact59 branchAxiom1), (fact62 branchAxiom1), (fact64 branchAxiom1), (fact65 branchAxiom1), (fact67 branchAxiom1), (fact73 branchAxiom1), (fact77 branchAxiom1), (fact80 branchAxiom1), (fact81 branchAxiom1), (fact83 branchAxiom1), (fact84 branchAxiom1), (fact86 branchAxiom1), (fact88 branchAxiom1), (fact89 branchAxiom1)⟩

namespace conditionalProof10
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic29 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((CompactSpace TopologyByExample.OnePointTodorcevicStrongS))))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace := by let := TopologyByExample.TodorcevicStrongSSpace.locallyCompactSpace branchAxiom1; infer_instance
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic32 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((T2Space TopologyByExample.OnePointTodorcevicStrongS) → (T2Space TopologyByExample.TodorcevicStrongSSpace)) ∧ ((T2Space TopologyByExample.OnePointTodorcevicStrongS) → (WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace)) ∧ ((T2Space TopologyByExample.TodorcevicStrongSSpace) → (WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace) → (T2Space TopologyByExample.OnePointTodorcevicStrongS)))) (fact1 branchAxiom1) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_lindelofSpace
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic6 (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) (SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)) : LindelofSpace TopologyByExample.TodorcevicStrongSSpace)) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic47 _ _ ((«conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((SecondCountableTopology TopologyByExample.OnePointTodorcevicStrongS) → (SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace)))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Finite TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic8 (Finite TopologyByExample.OnePointTodorcevicStrongS) (SecondCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : SecondCountableTopology TopologyByExample.OnePointTodorcevicStrongS)) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_countable
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic54 _ _ ((«conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (Countable TopologyByExample.OnePointTodorcevicStrongS) ↔ (Countable TopologyByExample.TodorcevicStrongSSpace))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.TodorcevicStrongSSpace ≤ Cardinal.continuum := TopologyByExample.todorcevicStrongS_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.OnePointTodorcevicStrongS ≤ Cardinal.continuum :=
  propLogic36 _ _ ((«conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (Cardinal.mk TopologyByExample.OnePointTodorcevicStrongS ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.TodorcevicStrongSSpace ≤ Cardinal.continuum))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.todorcevicStrongS_weightAtMostContinuum branchAxiom1
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic37 _ _ _ _ ((«conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace) → (T2Space TopologyByExample.TodorcevicStrongSSpace) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicStrongSSpace) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.OnePointTodorcevicStrongS)) ∧ ((WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace) → (T2Space TopologyByExample.TodorcevicStrongSSpace) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.OnePointTodorcevicStrongS) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicStrongSSpace)))) (fact2 branchAxiom1) (fact1 branchAxiom1) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (T1Space TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicStrongSSpace)) : T1Space TopologyByExample.TodorcevicStrongSSpace)) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic78 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((T1Space TopologyByExample.TodorcevicStrongSSpace) → (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) → (LindelofSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact14 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic6 (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.separableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic36 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (TopologicalSpace.SeparableSpace TopologyByExample.OnePointTodorcevicStrongS) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 (∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic36 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS := TopologyByExample.onePoint_todorcevicStrongS_frechetUrysohn branchAxiom1
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SequentialSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic2 (FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS) (SequentialSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : SequentialSpace TopologyByExample.OnePointTodorcevicStrongS)) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.todorcevicStrongS_hereditarilySeparable branchAxiom1
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic36 _ _ ((«conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicStrongSSpace))) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS)) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic2 (FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS)) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.firstCountableTopology
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SeqCompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic40 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace) → (SeqCompactSpace TopologyByExample.OnePointTodorcevicStrongS)))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic2 (FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace) (FrechetUrysohnSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicStrongSSpace)) : FrechetUrysohnSpace TopologyByExample.TodorcevicStrongSSpace)) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_fullyT4Space branchAxiom1
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic8 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace)) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic71 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (FrechetUrysohnSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace)) : DiscreteTopology TopologyByExample.TodorcevicStrongSSpace)) (fact29 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicStrongSSpace :=
  propLogic16 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicStrongSSpace) (T1Space TopologyByExample.TodorcevicStrongSSpace) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicStrongSSpace)) (fact14 branchAxiom1) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic0 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OnePointTodorcevicStrongS)) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace)) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic43 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace) → (T2Space TopologyByExample.TodorcevicStrongSSpace) → (WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace) → (CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS)))) (fact36 branchAxiom1) (fact1 branchAxiom1) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic18 (CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : ¬(CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic2 (CompactSpace TopologyByExample.OnePointTodorcevicStrongS) (CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS)) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic23 (CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (PerfectlyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)) (fact39 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic84 (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)) : LindelofSpace TopologyByExample.TodorcevicStrongSSpace)) (fact17 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ParacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic6 (TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) (ParacompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace)) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic47 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OnePointTodorcevicStrongS) → (ParacompactSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.scatteredSpace
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic36 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (TopologyByExample.ScatteredSpace TopologyByExample.OnePointTodorcevicStrongS) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.zeroDimensionalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace) → (WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace) → (ZeroDimensionalSpace TopologyByExample.OnePointTodorcevicStrongS)))) (fact46 branchAxiom1) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ExtremallyDisconnected TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic28 (ExtremallyDisconnected TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicStrongSSpace)) (fact1 branchAxiom1) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ExtremallyDisconnected TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic47 _ _ ((«conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((ExtremallyDisconnected TopologyByExample.OnePointTodorcevicStrongS) → (ExtremallyDisconnected TopologyByExample.TodorcevicStrongSSpace)))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic50 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((T1Space TopologyByExample.TodorcevicStrongSSpace) → (CompletelyRegularSpace TopologyByExample.OnePointTodorcevicStrongS) → (T2Space TopologyByExample.TodorcevicStrongSSpace)) ∧ ((T1Space TopologyByExample.TodorcevicStrongSSpace) → (CompletelyRegularSpace TopologyByExample.OnePointTodorcevicStrongS) → (WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace)) ∧ ((T2Space TopologyByExample.TodorcevicStrongSSpace) → (WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace) → (CompletelyRegularSpace TopologyByExample.OnePointTodorcevicStrongS)))) (fact1 branchAxiom1) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic51 (CompletelyRegularSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.FSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OnePointTodorcevicStrongS) (T2Space TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OnePointTodorcevicStrongS))) (fact50 branchAxiom1) (fact3 branchAxiom1) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) := by
  have h78 : (∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) := by
    clear * -
    let X : Type _ := TopologyByExample.OnePointTodorcevicStrongS
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)
  have h77 : ¬(∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) := propLogic62 (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) h78 (fact20 branchAxiom1) (fact15 branchAxiom1)
  exact h77
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.DyadicSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic20 (Countable TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.DyadicSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.ScatteredSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ («conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : Countable TopologyByExample.OnePointTodorcevicStrongS)) (fact45 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic27 (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS)) (fact20 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic28 (TopologyByExample.CorsonCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.SeparableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS)) (fact18 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic36 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (T1Space TopologyByExample.OnePointTodorcevicStrongS) ↔ (T1Space TopologyByExample.TodorcevicStrongSSpace))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TotallyDisconnectedSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic55 (TopologyByExample.ScatteredSpace TopologyByExample.OnePointTodorcevicStrongS) (T1Space TopologyByExample.OnePointTodorcevicStrongS) (TotallyDisconnectedSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : TotallyDisconnectedSpace TopologyByExample.OnePointTodorcevicStrongS)) (fact45 branchAxiom1) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic106 (CompactSpace TopologyByExample.TodorcevicStrongSSpace) (Countable TopologyByExample.TodorcevicStrongSSpace) (FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : Countable TopologyByExample.TodorcevicStrongSSpace)) (fact1 branchAxiom1) (fact44 branchAxiom1) (fact27 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(DiscreteTopology TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic56 _ _ ((«conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((DiscreteTopology TopologyByExample.OnePointTodorcevicStrongS) → (CompactSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PreconnectedSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic28 (PreconnectedSpace TopologyByExample.OnePointTodorcevicStrongS) (DiscreteTopology TopologyByExample.OnePointTodorcevicStrongS) (TotallyDisconnectedSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : DiscreteTopology TopologyByExample.OnePointTodorcevicStrongS)) (fact57 branchAxiom1) (fact59 branchAxiom1)
end conditionalProof10
open conditionalProof10 in
theorem conditionalWitness10 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (CompactSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (T2Space TopologyByExample.OnePointTodorcevicStrongS) ∧ (¬(Finite TopologyByExample.OnePointTodorcevicStrongS)) ∧ (¬(Countable TopologyByExample.OnePointTodorcevicStrongS)) ∧ (Cardinal.mk TopologyByExample.OnePointTodorcevicStrongS ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.OnePointTodorcevicStrongS) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)) ∧ (FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (SequentialSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (SeqCompactSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OnePointTodorcevicStrongS) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.OnePointTodorcevicStrongS)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OnePointTodorcevicStrongS)) ∧ (CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (ZeroDimensionalSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (¬(ExtremallyDisconnected TopologyByExample.OnePointTodorcevicStrongS)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.OnePointTodorcevicStrongS)) ∧ (¬(∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.OnePointTodorcevicStrongS)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.OnePointTodorcevicStrongS)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.OnePointTodorcevicStrongS)) ∧ (¬(PreconnectedSpace TopologyByExample.OnePointTodorcevicStrongS)) :=
  ⟨(fact0 branchAxiom1), (fact3 branchAxiom1), (fact7 branchAxiom1), (fact9 branchAxiom1), (fact11 branchAxiom1), (fact13 branchAxiom1), (fact16 branchAxiom1), (fact18 branchAxiom1), (fact20 branchAxiom1), (fact15 branchAxiom1), (fact21 branchAxiom1), (fact22 branchAxiom1), (fact25 branchAxiom1), (fact26 branchAxiom1), (fact28 branchAxiom1), (fact34 branchAxiom1), (fact38 branchAxiom1), (fact40 branchAxiom1), (fact43 branchAxiom1), (fact37 branchAxiom1), (fact24 branchAxiom1), (fact45 branchAxiom1), (fact47 branchAxiom1), (fact49 branchAxiom1), (fact51 branchAxiom1), (fact52 branchAxiom1), (fact53 branchAxiom1), (fact54 branchAxiom1), (fact55 branchAxiom1), (fact60 branchAxiom1)⟩

namespace conditionalProof11
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic29 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((CompactSpace TopologyByExample.OnePointTodorcevicStrongS))))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Finite Bool :=
  have h7 : Finite Bool := inferInstance
  let : Finite Bool := h7
  (by
    let X := Bool
    let h_finite := h7
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace Bool :=
  propLogic0 (CompactSpace Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (Bool)) : CompactSpace Bool)) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace (ℕ → Bool) :=
  propLogic57 _ _ ((«conditional_rule.countable-power-compact» (X := (Bool)) : (CompactSpace (ℕ → Bool)) ↔ (CompactSpace Bool))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (CompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (CompactSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (CompactSpace (ℕ → Bool)))) (fact0 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace := by let := TopologyByExample.TodorcevicStrongSSpace.locallyCompactSpace branchAxiom1; infer_instance
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic32 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((T2Space TopologyByExample.OnePointTodorcevicStrongS) → (T2Space TopologyByExample.TodorcevicStrongSSpace)) ∧ ((T2Space TopologyByExample.OnePointTodorcevicStrongS) → (WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace)) ∧ ((T2Space TopologyByExample.TodorcevicStrongSSpace) → (WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace) → (T2Space TopologyByExample.OnePointTodorcevicStrongS)))) (fact5 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (Bool)) : TopologicalSpace.MetrizableSpace Bool)) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space Bool :=
  propLogic2 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Bool)) : T2Space Bool)) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space (ℕ → Bool) :=
  propLogic57 _ _ ((«conditional_rule.countable-power-t2» (X := (Bool)) : (T2Space (ℕ → Bool)) ↔ (T2Space Bool))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (T2Space ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (T2Space TopologyByExample.OnePointTodorcevicStrongS) ∧ (T2Space (ℕ → Bool)))) (fact7 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Finite (ℕ → Bool)) :=
  propLogic6 (Countable (ℕ → Bool)) (Finite (ℕ → Bool)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (ℕ → Bool)) : Countable (ℕ → Bool))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Finite ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (Finite ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (Finite TopologyByExample.OnePointTodorcevicStrongS) ∧ (Finite (ℕ → Bool)))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (T1Space TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicStrongSSpace)) : T1Space TopologyByExample.TodorcevicStrongSSpace)) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic36 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (T1Space TopologyByExample.OnePointTodorcevicStrongS) ↔ (T1Space TopologyByExample.TodorcevicStrongSSpace))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space Bool :=
  propLogic0 (T1Space Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (Bool)) : T1Space Bool)) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space (ℕ → Bool) :=
  propLogic57 _ _ ((«conditional_rule.countable-power-t1» (X := (Bool)) : (T1Space (ℕ → Bool)) ↔ (T1Space Bool))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-t1» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (T1Space ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (T1Space TopologyByExample.OnePointTodorcevicStrongS) ∧ (T1Space (ℕ → Bool)))) (fact17 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic50 _ _ _ _ ((«conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((T1Space TopologyByExample.TodorcevicStrongSSpace) → (NormalSpace TopologyByExample.OnePointTodorcevicStrongS) → (T2Space TopologyByExample.TodorcevicStrongSSpace)) ∧ ((T1Space TopologyByExample.TodorcevicStrongSSpace) → (NormalSpace TopologyByExample.OnePointTodorcevicStrongS) → (WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace)) ∧ ((T2Space TopologyByExample.TodorcevicStrongSSpace) → (WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace) → (NormalSpace TopologyByExample.OnePointTodorcevicStrongS)))) (fact5 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h42 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h41 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) h42 (fact22 branchAxiom1)
    exact h41
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace (ℕ → Bool) :=
  propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (NormalSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)) : NormalSpace (ℕ → Bool))) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-normal» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (NormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (NormalSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (NormalSpace (ℕ → Bool)))) (fact21 branchAxiom1) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic2 (CompactSpace TopologyByExample.OnePointTodorcevicStrongS) (CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS)) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_lindelofSpace
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic78 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((T1Space TopologyByExample.TodorcevicStrongSSpace) → (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) → (LindelofSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact16 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic23 (CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (PerfectlyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)) (fact26 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (PerfectlyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (PerfectlyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (PerfectlyNormalSpace (ℕ → Bool)))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic93 (Countable ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) (NormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) (PerfectlyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) (T1Space ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) (fun _ _ _ ↦ («conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) : PerfectlyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) (fact20 branchAxiom1) (fact25 branchAxiom1) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.TodorcevicStrongSSpace ≤ Cardinal.continuum := TopologyByExample.todorcevicStrongS_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.OnePointTodorcevicStrongS ≤ Cardinal.continuum :=
  propLogic36 _ _ ((«conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (Cardinal.mk TopologyByExample.OnePointTodorcevicStrongS ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.TodorcevicStrongSSpace ≤ Cardinal.continuum))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic0 (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1) : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum)) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) ≤ Cardinal.continuum :=
  propLogic31 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (Cardinal.mk ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OnePointTodorcevicStrongS ≤ Cardinal.continuum) ∧ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum))) (fact33 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.todorcevicStrongS_weightAtMostContinuum branchAxiom1
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic37 _ _ _ _ ((«conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace) → (T2Space TopologyByExample.TodorcevicStrongSSpace) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicStrongSSpace) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.OnePointTodorcevicStrongS)) ∧ ((WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace) → (T2Space TopologyByExample.TodorcevicStrongSSpace) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.OnePointTodorcevicStrongS) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicStrongSSpace)))) (fact6 branchAxiom1) (fact5 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SecondCountableTopology Bool :=
  propLogic2 (Finite Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (Bool)) : SecondCountableTopology Bool)) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic2 (SecondCountableTopology Bool) (TopologyByExample.WeightAtMostContinuum Bool) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum Bool)) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic2 (TopologyByExample.WeightAtMostContinuum Bool) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum (ℕ → Bool))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)))) (fact38 branchAxiom1) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic6 (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologicalSpace.MetrizableSpace (ℕ → Bool)))) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.separableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic36 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (TopologicalSpace.SeparableSpace TopologyByExample.OnePointTodorcevicStrongS) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace))) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace Bool :=
  propLogic2 (SecondCountableTopology Bool) (TopologicalSpace.SeparableSpace Bool) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (Bool)) : TopologicalSpace.SeparableSpace Bool)) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic57 _ _ ((«conditional_rule.countable-power-separable» (X := (Bool)) : (TopologicalSpace.SeparableSpace (ℕ → Bool)) ↔ (TopologicalSpace.SeparableSpace Bool))) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (TopologicalSpace.SeparableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologicalSpace.SeparableSpace (ℕ → Bool)))) (fact46 branchAxiom1) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 (∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic36 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ → Bool)) : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ S : Set (Set ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic31 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (∀ S : Set (Set ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) (fact51 branchAxiom1) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(FirstCountableTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (FirstCountableTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) ∧ (FirstCountableTopology (ℕ → Bool)))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS := TopologyByExample.onePoint_todorcevicStrongS_frechetUrysohn branchAxiom1
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology Bool :=
  propLogic0 (FirstCountableTopology Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (Bool)) : FirstCountableTopology Bool)) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology (ℕ → Bool) :=
  propLogic57 _ _ ((«conditional_rule.countable-power-first-countable» (X := (Bool)) : (FirstCountableTopology (ℕ → Bool)) ↔ (FirstCountableTopology Bool))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace (ℕ → Bool) :=
  propLogic2 (FirstCountableTopology (ℕ → Bool)) (FrechetUrysohnSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → Bool)) : FrechetUrysohnSpace (ℕ → Bool))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (FrechetUrysohnSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (FrechetUrysohnSpace (ℕ → Bool)))) (fact55 branchAxiom1) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SequentialSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic2 (FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS) (SequentialSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : SequentialSpace TopologyByExample.OnePointTodorcevicStrongS)) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SequentialSpace (ℕ → Bool) :=
  propLogic2 (FrechetUrysohnSpace (ℕ → Bool)) (SequentialSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ → Bool)) : SequentialSpace (ℕ → Bool))) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SequentialSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (SequentialSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (SequentialSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (SequentialSpace (ℕ → Bool)))) (fact60 branchAxiom1) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.todorcevicStrongS_hereditarilySeparable branchAxiom1
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic36 _ _ ((«conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicStrongSSpace))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS)) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SecondCountableTopology (ℕ → Bool) :=
  propLogic57 _ _ ((«conditional_rule.countable-power-second-countable» (X := (Bool)) : (SecondCountableTopology (ℕ → Bool)) ↔ (SecondCountableTopology Bool))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (SecondCountableTopology (ℕ → Bool)) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)) : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic0 (TopologyByExample.CountablyTightSpace (ℕ → Bool)) (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)) : TopologyByExample.CountablyTightSpace (ℕ → Bool))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (TopologyByExample.CountablyTightSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.CountablyTightSpace (ℕ → Bool)))) (fact65 branchAxiom1) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic2 (FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS)) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h122 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h121 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic2 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) h122 (fact22 branchAxiom1)
    exact h121
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.RadialSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (TopologyByExample.RadialSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.RadialSpace (ℕ → Bool)))) (fact70 branchAxiom1) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.firstCountableTopology
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SeqCompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic40 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace) → (SeqCompactSpace TopologyByExample.OnePointTodorcevicStrongS)))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Countable Bool :=
  propLogic0 (Countable Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Bool)) : Countable Bool)) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SeqCompactSpace Bool :=
  propLogic55 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)) : SeqCompactSpace Bool)) (fact2 branchAxiom1) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SeqCompactSpace (ℕ → Bool) :=
  propLogic57 _ _ ((«conditional_rule.countable-power-sequentially-compact» (X := (Bool)) : (SeqCompactSpace (ℕ → Bool)) ↔ (SeqCompactSpace Bool))) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SeqCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (SeqCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (SeqCompactSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (SeqCompactSpace (ℕ → Bool)))) (fact74 branchAxiom1) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic65 (Finite (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool))) (fact77 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic42 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OnePointTodorcevicStrongS) → (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OnePointTodorcevicStrongS) ∨ (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool))))) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace)) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic43 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace) → (T2Space TopologyByExample.TodorcevicStrongSSpace) → (WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace) → (CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS)))) (fact82 branchAxiom1) (fact5 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic18 (CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : ¬(CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS))) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic18 (CompletelyNormalSpace (ℕ → Bool)) (TopologyByExample.ContainsBetaNat (ℕ → Bool)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)) : ¬(CompletelyNormalSpace (ℕ → Bool)))) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic46 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS) → (TopologyByExample.ContainsBetaNat ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ ((TopologyByExample.ContainsBetaNat (ℕ → Bool)) → (TopologyByExample.ContainsBetaNat ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ ((TopologyByExample.ContainsBetaNat ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) → (TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS) ∨ (TopologyByExample.ContainsBetaNat (ℕ → Bool))))) (fact84 branchAxiom1) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic84 (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)) : LindelofSpace TopologyByExample.TodorcevicStrongSSpace)) (fact45 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ParacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic6 (TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) (ParacompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace)) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic47 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OnePointTodorcevicStrongS) → (ParacompactSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)))) (fact89 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (CompletelyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (CompletelyNormalSpace (ℕ → Bool)))) (fact83 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)))) (fact64 branchAxiom1) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Subsingleton Bool) :=
  have h163 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h163
  (by
    let X := Bool
    let h_nontrivial := h163
    exact (not_subsingleton X))
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic69 _ _ ((«conditional_rule.countable-power-scattered» (X := (Bool)) : ((TopologyByExample.ScatteredSpace (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (TopologyByExample.ScatteredSpace (ℕ → Bool))))) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (TopologyByExample.ScatteredSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.ScatteredSpace (ℕ → Bool)))) (fact94 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.zeroDimensionalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace) → (WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace) → (ZeroDimensionalSpace TopologyByExample.OnePointTodorcevicStrongS)))) (fact96 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace Bool :=
  propLogic2 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)) : ZeroDimensionalSpace Bool)) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic57 _ _ ((«conditional_rule.countable-power-zero-dimensional» (X := (Bool)) : (ZeroDimensionalSpace (ℕ → Bool)) ↔ (ZeroDimensionalSpace Bool))) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (ZeroDimensionalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (ZeroDimensionalSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (ZeroDimensionalSpace (ℕ → Bool)))) (fact97 branchAxiom1) (fact99 branchAxiom1)
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic71 (Finite (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)) : Finite (ℕ → Bool))) (fact77 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic28 (ExtremallyDisconnected (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)) : TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool))) (fact11 branchAxiom1) (fact101 branchAxiom1)
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ExtremallyDisconnected ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (ExtremallyDisconnected ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (ExtremallyDisconnected TopologyByExample.OnePointTodorcevicStrongS) ∧ (ExtremallyDisconnected (ℕ → Bool)))) (fact102 branchAxiom1)
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace Bool :=
  propLogic0 (CompletelyRegularSpace Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)) : CompletelyRegularSpace Bool)) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic57 _ _ ((«conditional_rule.countable-power-completely-regular» (X := (Bool)) : (CompletelyRegularSpace (ℕ → Bool)) ↔ (CompletelyRegularSpace Bool))) (fact104 branchAxiom1)
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic51 (CompletelyRegularSpace (ℕ → Bool)) (TopologyByExample.FSpace (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)))) (fact105 branchAxiom1) (fact11 branchAxiom1) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (TopologyByExample.FSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.FSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.FSpace (ℕ → Bool)))) (fact106 branchAxiom1)
@[nolint unusedArguments]
theorem fact108 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) := by
  have h190 : (∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) := by
    clear * -
    let X : Type _ := TopologyByExample.OnePointTodorcevicStrongS
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)
  have h189 : ¬(∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) := propLogic62 (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) h190 (fact51 branchAxiom1) (fact28 branchAxiom1)
  exact h189
@[nolint unusedArguments]
theorem fact109 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(∃ o : LinearOrder ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic87 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : ((CompactSpace TopologyByExample.OnePointTodorcevicStrongS) → (CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.OnePointTodorcevicStrongS) → (CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.OnePointTodorcevicStrongS) → (CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)))) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact108 branchAxiom1)
@[nolint unusedArguments]
theorem fact110 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.scatteredSpace
@[nolint unusedArguments]
theorem fact111 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic36 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (TopologyByExample.ScatteredSpace TopologyByExample.OnePointTodorcevicStrongS) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace))) (fact110 branchAxiom1)
@[nolint unusedArguments]
theorem fact112 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_countable
@[nolint unusedArguments]
theorem fact113 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic54 _ _ ((«conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (Countable TopologyByExample.OnePointTodorcevicStrongS) ↔ (Countable TopologyByExample.TodorcevicStrongSSpace))) (fact112 branchAxiom1)
@[nolint unusedArguments]
theorem fact114 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.DyadicSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic20 (Countable TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.DyadicSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.ScatteredSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ («conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : Countable TopologyByExample.OnePointTodorcevicStrongS)) (fact111 branchAxiom1) (fact113 branchAxiom1)
@[nolint unusedArguments]
theorem fact115 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (TopologyByExample.DyadicSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.DyadicSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.DyadicSpace (ℕ → Bool)))) (fact114 branchAxiom1)
@[nolint unusedArguments]
theorem fact116 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic27 (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS)) (fact51 branchAxiom1) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact117 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (TopologyByExample.EberleinCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)))) (fact116 branchAxiom1)
@[nolint unusedArguments]
theorem fact118 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic28 (TopologyByExample.CorsonCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.SeparableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) : TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS)) (fact46 branchAxiom1) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact119 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : (TopologyByExample.CorsonCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)))) (fact118 branchAxiom1)
@[nolint unusedArguments]
theorem fact120 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PreconnectedSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  have _h209 : Nonempty TopologyByExample.OnePointTodorcevicStrongS := inferInstance
  have _h210 : Nonempty (ℕ → Bool) := inferInstance
  propLogic77 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)) : ((PreconnectedSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) → False)))
end conditionalProof11
open conditionalProof11 in
theorem conditionalWitness11 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (CompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (T2Space ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (¬(Finite ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (¬(Countable ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (Cardinal.mk ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (∀ S : Set (Set ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (SequentialSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (SeqCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (CompletelyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) :=
  ⟨(fact4 branchAxiom1), (fact12 branchAxiom1), (fact15 branchAxiom1), (fact31 branchAxiom1), (fact36 branchAxiom1), (fact42 branchAxiom1), (fact44 branchAxiom1), (fact49 branchAxiom1), (fact53 branchAxiom1), (fact54 branchAxiom1), (fact59 branchAxiom1), (fact62 branchAxiom1), (fact69 branchAxiom1), (fact72 branchAxiom1), (fact78 branchAxiom1), (fact80 branchAxiom1), (fact86 branchAxiom1), (fact30 branchAxiom1), (fact90 branchAxiom1), (fact91 branchAxiom1), (fact92 branchAxiom1), (fact95 branchAxiom1), (fact100 branchAxiom1), (fact103 branchAxiom1), (fact107 branchAxiom1), (fact109 branchAxiom1), (fact115 branchAxiom1), (fact117 branchAxiom1), (fact119 branchAxiom1), (fact120 branchAxiom1)⟩

namespace conditionalProof22
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.compactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.t2Space_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := TopologyByExample.Ostaszewski.not_sequentialSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic8 (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic8 (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic6 (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (SecondCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic8 (Finite (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (SecondCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : SecondCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic0 (T1Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : T1Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.completelyNormalSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic2 (CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (NormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : NormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic2 (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (CountablyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : CountablyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic23 (CountablyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact10 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic93 (Countable (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (NormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (T1Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ _ ↦ («conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : PerfectlyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact7 branchAxiom1) (fact9 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ≤ Cardinal.continuum := TopologyByExample.Ostaszewski.cardinalityAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.weightAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic6 (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.hereditarilySeparableSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic2 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : ∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic0 (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic62 (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ ↦ («conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact19 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.seqCompactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic65 (Finite (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact21 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic18 (CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : ¬(CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic66 (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ _ ↦ («conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.scatteredSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic2 (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic70 (ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact26 branchAxiom1) (fact1 branchAxiom1) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic25 (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.FSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Finite (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (h4 := h4) : TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact6 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic8 (ExtremallyDisconnected (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.FSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : TopologyByExample.FSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) := by
  have h44 : (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) → (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))
  have h43 : ¬(∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) := propLogic62 (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) h44 (fact18 branchAxiom1) (fact4 branchAxiom1)
  exact h43
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic27 (CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.DyadicSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ ↦ («conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : TopologicalSpace.MetrizableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact8 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic8 (TopologyByExample.CorsonCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic6 (TopologyByExample.CorsonCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.EberleinCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : TopologyByExample.CorsonCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic55 (TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (T1Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : TotallyDisconnectedSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact25 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic8 (DiscreteTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : TopologicalSpace.MetrizableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic28 (PreconnectedSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (DiscreteTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : DiscreteTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact34 branchAxiom1) (fact35 branchAxiom1)
end conditionalProof22
open conditionalProof22 in
theorem conditionalWitness22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (¬(Finite (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(Countable (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (Cardinal.mk (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (¬(ExtremallyDisconnected (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(PreconnectedSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  ⟨(fact0 branchAxiom1), (fact1 branchAxiom1), (fact6 branchAxiom1), (fact12 branchAxiom1), (fact13 branchAxiom1), (fact14 branchAxiom1), (fact15 branchAxiom1), (fact17 branchAxiom1), (fact18 branchAxiom1), (fact4 branchAxiom1), (fact3 branchAxiom1), (fact2 branchAxiom1), (fact19 branchAxiom1), (fact20 branchAxiom1), (fact21 branchAxiom1), (fact22 branchAxiom1), (fact23 branchAxiom1), (fact11 branchAxiom1), (fact24 branchAxiom1), (fact8 branchAxiom1), (fact16 branchAxiom1), (fact25 branchAxiom1), (fact27 branchAxiom1), (fact29 branchAxiom1), (fact28 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1), (fact33 branchAxiom1), (fact32 branchAxiom1), (fact36 branchAxiom1)⟩

namespace conditionalProof39
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.compactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic29 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)) : ((CompactSpace (OnePoint TopologyByExample.OpenLongRay)))))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic30 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.t2Space_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h8 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h7 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) h8 (fact4 branchAxiom1)
    exact h7
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic32 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)) : ((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (T2Space TopologyByExample.OpenLongRay)) ∧ ((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay)) ∧ ((T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (T2Space (OnePoint TopologyByExample.OpenLongRay))))) (fact5 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic30 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)))) (fact3 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic6 (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)) : ∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic8 (SecondCountableTopology TopologyByExample.OpenLongRay) (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)) : TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay)) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic47 _ _ ((«conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)) : ((SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (SecondCountableTopology TopologyByExample.OpenLongRay)))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic8 (Finite (OnePoint TopologyByExample.OpenLongRay)) (SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) : SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (Finite ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (Finite (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (Finite (OnePoint TopologyByExample.OpenLongRay)))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic54 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OpenLongRay)) : (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic8 (Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) (TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) : TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ≤ Cardinal.continuum := TopologyByExample.Ostaszewski.cardinalityAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.OpenLongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.openLongRay
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.OpenLongRay ≤ Cardinal.continuum :=
  propLogic0 (Cardinal.mk TopologyByExample.OpenLongRay ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.OpenLongRay = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.OpenLongRay)) (h1 := h1) : Cardinal.mk TopologyByExample.OpenLongRay ≤ Cardinal.continuum)) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum :=
  propLogic36 _ _ ((«conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.OpenLongRay)) : (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OpenLongRay ≤ Cardinal.continuum))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum :=
  propLogic30 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) ↔ (Cardinal.mk (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum))) (fact18 branchAxiom1) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.weightAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic13 (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum) (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) (T2Space (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.OpenLongRay)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay))) (fact1 branchAxiom1) (fact7 branchAxiom1) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic30 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)))) (fact23 branchAxiom1) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic47 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)) : ((PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) → (PerfectlyNormalSpace TopologyByExample.OpenLongRay)))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic8 (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) : PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic54 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)) : (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 (T1Space TopologyByExample.OpenLongRay) (T2Space TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)) : T1Space TopologyByExample.OpenLongRay)) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic27 (TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay) (LindelofSpace TopologyByExample.OpenLongRay) (ParacompactSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)) : ParacompactSpace TopologyByExample.OpenLongRay)) (fact33 branchAxiom1) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic78 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)) : ((T1Space TopologyByExample.OpenLongRay) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (LindelofSpace TopologyByExample.OpenLongRay)))) (fact32 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_sequentialSpace
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic8 (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) : SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.hereditarilySeparableSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic0 (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := TopologyByExample.Ostaszewski.not_sequentialSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic8 (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic62 (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ ↦ («conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact45 branchAxiom1) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic75 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.seqCompactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic40 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OpenLongRay)) : ((FirstCountableTopology TopologyByExample.OpenLongRay) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay))))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic30 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay)))) (fact50 branchAxiom1) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace TopologyByExample.OpenLongRay :=
  propLogic2 (FirstCountableTopology TopologyByExample.OpenLongRay) (FrechetUrysohnSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenLongRay)) : FrechetUrysohnSpace TopologyByExample.OpenLongRay)) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic8 (DiscreteTopology TopologyByExample.OpenLongRay) (TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)) : TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay)) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) :=
  propLogic71 (DiscreteTopology TopologyByExample.OpenLongRay) (FrechetUrysohnSpace TopologyByExample.OpenLongRay) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OpenLongRay)) : DiscreteTopology TopologyByExample.OpenLongRay)) (fact54 branchAxiom1) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay :=
  propLogic16 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) (T1Space TopologyByExample.OpenLongRay) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OpenLongRay)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay)) (fact32 branchAxiom1) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic0 (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OpenLongRay)) : TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay))) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic76 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) → (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay))))) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.completelyNormalSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic18 (CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : ¬(CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h93 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h92 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) h93 (fact4 branchAxiom1)
    exact h92
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic43 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)) : ((CompletelyNormalSpace TopologyByExample.OpenLongRay) → (T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay))))) (fact63 branchAxiom1) (fact5 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic18 (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic45 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) → (TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay))))) (fact62 branchAxiom1) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (PerfectlyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic47 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OpenLongRay)) : ((TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (ParacompactSpace TopologyByExample.OpenLongRay)))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)))) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic30 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) (fact61 branchAxiom1) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic6 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic15 (DiscreteTopology TopologyByExample.OpenLongRay) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)) : DiscreteTopology TopologyByExample.OpenLongRay)) (fact73 branchAxiom1) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic54 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)) : (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 (PreconnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)) : PreconnectedSpace TopologyByExample.OpenLongRay)) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic8 (IndiscreteTopology TopologyByExample.OpenLongRay) (PerfectlyNormalSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)) : PerfectlyNormalSpace TopologyByExample.OpenLongRay)) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic23 (PreconnectedSpace TopologyByExample.OpenLongRay) (IndiscreteTopology TopologyByExample.OpenLongRay) (ZeroDimensionalSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)) : IndiscreteTopology TopologyByExample.OpenLongRay)) (fact78 branchAxiom1) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic47 _ _ ((«conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)) : ((ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) → (ZeroDimensionalSpace TopologyByExample.OpenLongRay)))) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)))) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreirreducibleSpace TopologyByExample.OpenLongRay) :=
  propLogic6 (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)) : ∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected TopologyByExample.OpenLongRay) :=
  propLogic27 (PreconnectedSpace TopologyByExample.OpenLongRay) (ExtremallyDisconnected TopologyByExample.OpenLongRay) (PreirreducibleSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.OpenLongRay)) : PreirreducibleSpace TopologyByExample.OpenLongRay)) (fact78 branchAxiom1) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic47 _ _ ((«conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.OpenLongRay)) : ((ExtremallyDisconnected (OnePoint TopologyByExample.OpenLongRay)) → (ExtremallyDisconnected TopologyByExample.OpenLongRay)))) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (ExtremallyDisconnected ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (ExtremallyDisconnected (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (ExtremallyDisconnected (OnePoint TopologyByExample.OpenLongRay)))) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic50 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)) : ((T1Space TopologyByExample.OpenLongRay) → (CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay)) → (T2Space TopologyByExample.OpenLongRay)) ∧ ((T1Space TopologyByExample.OpenLongRay) → (CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay)) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay)) ∧ ((T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay))))) (fact5 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic51 (CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) (T2Space (OnePoint TopologyByExample.OpenLongRay)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OpenLongRay)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)))) (fact87 branchAxiom1) (fact7 branchAxiom1) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.FSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (TopologyByExample.FSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay)))) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 (TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay))) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder) := by
  have h143 : (∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) → (LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay))
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay))
  have h140 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder) := propLogic28 (∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder) (LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) h143 (fact91 branchAxiom1) (fact92 branchAxiom1)
  exact h140
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder) :=
  propLogic7 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder) → (∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ ((CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder) → (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder)) ∧ ((CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder)))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic6 (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (OnePoint TopologyByExample.OpenLongRay)) : ∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.DyadicSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (TopologyByExample.DyadicSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OpenLongRay)))) (fact95 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic8 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) : FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic6 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) : TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay))) (fact97 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.EberleinCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (TopologyByExample.EberleinCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)))) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.CorsonCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ↔ (TopologyByExample.CorsonCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)))) (fact97 branchAxiom1)
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h158 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  have _h159 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic77 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((PreconnectedSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) → False)))
end conditionalProof39
open conditionalProof39 in
theorem conditionalWitness39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) :=
  ⟨(fact2 branchAxiom1), (fact8 branchAxiom1), (fact14 branchAxiom1), (fact17 branchAxiom1), (fact22 branchAxiom1), (fact25 branchAxiom1), (fact29 branchAxiom1), (fact16 branchAxiom1), (fact31 branchAxiom1), (fact37 branchAxiom1), (fact40 branchAxiom1), (fact41 branchAxiom1), (fact43 branchAxiom1), (fact49 branchAxiom1), (fact53 branchAxiom1), (fact60 branchAxiom1), (fact66 branchAxiom1), (fact67 branchAxiom1), (fact69 branchAxiom1), (fact70 branchAxiom1), (fact72 branchAxiom1), (fact76 branchAxiom1), (fact82 branchAxiom1), (fact86 branchAxiom1), (fact89 branchAxiom1), (fact94 branchAxiom1), (fact96 branchAxiom1), (fact99 branchAxiom1), (fact100 branchAxiom1), (fact101 branchAxiom1)⟩

namespace conditionalProof43
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.compactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Finite Bool :=
  have h6 : Finite Bool := inferInstance
  let : Finite Bool := h6
  (by
    let X := Bool
    let h_finite := h6
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace Bool :=
  propLogic0 (CompactSpace Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (Bool)) : CompactSpace Bool)) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (ℕ → Bool) :=
  propLogic57 _ _ ((«conditional_rule.countable-power-compact» (X := (Bool)) : (CompactSpace (ℕ → Bool)) ↔ (CompactSpace Bool))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool)) : (CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ↔ (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (CompactSpace (ℕ → Bool)))) (fact0 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.compactSpace
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-compact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (CompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space))) (fact4 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.t2Space_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (Bool)) : TopologicalSpace.MetrizableSpace Bool)) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space Bool :=
  propLogic2 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Bool)) : T2Space Bool)) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (ℕ → Bool) :=
  propLogic57 _ _ ((«conditional_rule.countable-power-t2» (X := (Bool)) : (T2Space (ℕ → Bool)) ↔ (T2Space Bool))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool)) : (T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ↔ (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (T2Space (ℕ → Bool)))) (fact7 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder := TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h22 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
    have h21 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := propLogic2 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) h22 (fact13 branchAxiom1)
    exact h21
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-t2» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (T2Space (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (T2Space TopologyByExample.ClosedOrdinalCPlus.Space))) (fact12 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 (SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space)) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-finite» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (Finite (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (Finite ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (Finite TopologyByExample.ClosedOrdinalCPlus.Space))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h35 : (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    let : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h34 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic73 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h35 (fact5 branchAxiom1) (fact13 branchAxiom1) (fact20 branchAxiom1)
  exact h34
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h36 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h33 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic74 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h36 (fact13 branchAxiom1) (fact21 branchAxiom1)
  exact h33
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic6 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-separable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (TopologicalSpace.SeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space))) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic8 (Countable (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) (TopologicalSpace.SeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) : TopologicalSpace.SeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) :=
  propLogic58 (Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space)) (fact5 branchAxiom1) (fact14 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (Cardinal.mk (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum) ↔ (Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (TopologyByExample.WeightAtMostContinuum (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic6 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-metrizable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (TopologicalSpace.MetrizableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (TopologicalSpace.MetrizableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (∀ S : Set (Set (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-first-countable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (FirstCountableTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space))) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h58 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h57 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic74 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h58 (fact13 branchAxiom1) (fact21 branchAxiom1)
  exact h57
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic6 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 (FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space)) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (FrechetUrysohnSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-sequential» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (SequentialSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (TopologyByExample.CountablyTightSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.hereditarilySeparableSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic0 (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := TopologyByExample.Ostaszewski.not_sequentialSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic8 (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic62 (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ ↦ («conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact40 branchAxiom1) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool)) : (TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.RadialSpace (ℕ → Bool)))) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-radial» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (TopologyByExample.RadialSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.seqCompactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Countable Bool :=
  propLogic0 (Countable Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Bool)) : Countable Bool)) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace Bool :=
  propLogic55 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)) : SeqCompactSpace Bool)) (fact2 branchAxiom1) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (ℕ → Bool) :=
  propLogic57 _ _ ((«conditional_rule.countable-power-sequentially-compact» (X := (Bool)) : (SeqCompactSpace (ℕ → Bool)) ↔ (SeqCompactSpace Bool))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool)) : (SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ↔ (SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (SeqCompactSpace (ℕ → Bool)))) (fact46 branchAxiom1) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic4 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) (fact5 branchAxiom1) (fact14 branchAxiom1) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (SeqCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space))) (fact50 branchAxiom1) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic65 (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space)) (fact52 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) :=
  propLogic42 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) → (TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) → (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space)))) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.completelyNormalSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic18 (CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : ¬(CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h98 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h97 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) h98 (fact58 branchAxiom1)
    exact h97
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic18 (CompletelyNormalSpace (ℕ → Bool)) (TopologyByExample.ContainsBetaNat (ℕ → Bool)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)) : ¬(CompletelyNormalSpace (ℕ → Bool)))) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic46 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool)) : ((TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) → (TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)))) ∧ ((TopologyByExample.ContainsBetaNat (ℕ → Bool)) → (TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)))) ∧ ((TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) → (TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∨ (TopologyByExample.ContainsBetaNat (ℕ → Bool))))) (fact57 branchAxiom1) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h103 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h102 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h103 (fact13 branchAxiom1)
    exact h102
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic18 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ¬(CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space))) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic46 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ((TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) → (TopologyByExample.ContainsBetaNat (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.ContainsBetaNat (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ ((TopologyByExample.ContainsBetaNat (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) → (TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space)))) (fact61 branchAxiom1) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic2 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic23 (CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) (fact65 branchAxiom1) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (PerfectlyNormalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space))) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool)) : (CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ↔ (CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (CompletelyNormalSpace (ℕ → Bool)))) (fact56 branchAxiom1) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-completely-normal» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (CompletelyNormalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space))) (fact69 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic6 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Subsingleton Bool) :=
  have h126 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h126
  (by
    let X := Bool
    let h_nontrivial := h126
    exact (not_subsingleton X))
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic69 _ _ ((«conditional_rule.countable-power-scattered» (X := (Bool)) : ((TopologyByExample.ScatteredSpace (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (TopologyByExample.ScatteredSpace (ℕ → Bool))))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool)) : (TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace (ℕ → Bool)))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic35 _ _ _ ((«conditional_rule.sum-scattered» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (TopologyByExample.ScatteredSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic2 (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.scatteredSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic70 (ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact77 branchAxiom1) (fact7 branchAxiom1) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace Bool :=
  propLogic2 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)) : ZeroDimensionalSpace Bool)) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic57 _ _ ((«conditional_rule.countable-power-zero-dimensional» (X := (Bool)) : (ZeroDimensionalSpace (ℕ → Bool)) ↔ (ZeroDimensionalSpace Bool))) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool)) : (ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ↔ (ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (ZeroDimensionalSpace (ℕ → Bool)))) (fact79 branchAxiom1) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic2 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic70 (ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space)) (fact83 branchAxiom1) (fact14 branchAxiom1) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) :=
  propLogic31 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (ZeroDimensionalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space))) (fact82 branchAxiom1) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic25 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space)) (fact5 branchAxiom1) (fact14 branchAxiom1) (fact18 branchAxiom1) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 (ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space)) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (ExtremallyDisconnected (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (ExtremallyDisconnected ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space))) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-f-space» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (TopologyByExample.FSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (TopologyByExample.FSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space))) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic2 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : ∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic8 (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) : FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) := by
  have h163 : (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) → (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))
  have h156 : ¬(∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) := propLogic62 (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) h163 (fact91 branchAxiom1) (fact92 branchAxiom1)
  exact h156
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic87 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool)) : ((CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) → (CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ ((CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) → (CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) _ o.toPreorder) → (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder)) ∧ ((CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) → (CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)))) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder) :=
  propLogic87 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ((CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder)) ∧ ((CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder) → (∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ ((CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)))) (fact4 branchAxiom1) (fact5 branchAxiom1) (fact94 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic27 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ ↦ («conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) (fact62 branchAxiom1) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-dyadic» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (TopologyByExample.DyadicSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (TopologyByExample.DyadicSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space))) (fact96 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h173 : (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h172 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic24 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) h173 (fact13 branchAxiom1) (fact29 branchAxiom1)
  exact h172
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic6 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (TopologyByExample.EberleinCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space))) (fact99 branchAxiom1)
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic33 _ _ _ ((«conditional_rule.sum-corson-compact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : (TopologyByExample.CorsonCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ↔ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space))) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  have h180 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h180
  have _h179 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  have _h181 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic77 _ ((«conditional_rule.sum-not-connected» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)) : ((PreconnectedSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) → False)))
end conditionalProof43
open conditionalProof43 in
theorem conditionalWitness43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (T2Space (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(Finite (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Countable (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Cardinal.mk (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∀ S : Set (Set (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(FrechetUrysohnSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(SequentialSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.RadialSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (SeqCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PerfectlyNormalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompletelyNormalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (ZeroDimensionalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(ExtremallyDisconnected (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) :=
  ⟨(fact6 branchAxiom1), (fact15 branchAxiom1), (fact19 branchAxiom1), (fact25 branchAxiom1), (fact27 branchAxiom1), (fact28 branchAxiom1), (fact30 branchAxiom1), (fact24 branchAxiom1), (fact31 branchAxiom1), (fact32 branchAxiom1), (fact36 branchAxiom1), (fact37 branchAxiom1), (fact38 branchAxiom1), (fact45 branchAxiom1), (fact53 branchAxiom1), (fact55 branchAxiom1), (fact64 branchAxiom1), (fact67 branchAxiom1), (fact68 branchAxiom1), (fact70 branchAxiom1), (fact72 branchAxiom1), (fact76 branchAxiom1), (fact85 branchAxiom1), (fact88 branchAxiom1), (fact89 branchAxiom1), (fact95 branchAxiom1), (fact97 branchAxiom1), (fact100 branchAxiom1), (fact101 branchAxiom1), (fact102 branchAxiom1)⟩

end TopologyByExample.Generated.SliceCheckConditionalCompactHausdorff05
