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
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6ChCorson
public import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
public import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompactHausdorffOstaszewski
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.TodorcevicStrongS
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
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
public import TopologyByExample.Theorems.CompactHausdorffExamples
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
public import TopologyByExample.Theorems.HasClosedPoint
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
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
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
public import TopologyByExample.Theorems.SplittingNumber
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

namespace conditionalProof3
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) := TopologyByExample.SuslinDoubleArrow.Conditional.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic1 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic2 _ _ _ (fact2 branchAxiom1) (fact3 branchAxiom1) («conditional_rule.sum-compact» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) := TopologyByExample.SuslinDoubleArrow.Conditional.t2Space
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ (fact5 branchAxiom1) (fact6 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic7 _ _ _ (fact8 branchAxiom1) (fact9 branchAxiom1) («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic2 _ _ _ (fact7 branchAxiom1) (fact10 branchAxiom1) («conditional_rule.sum-t2» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic8 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic9 _ _ (fact13 branchAxiom1) («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic10 _ _ (fact14 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ (fact15 branchAxiom1) («conditional_rule.sum-finite» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinDoubleArrow.Conditional.not_separableSpace
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic12 _ _ _ (fact17 branchAxiom1) («conditional_rule.sum-separable» (X := (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ (fact18 branchAxiom1) («conditional_rule.sum-separable» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Countable (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic10 _ _ (fact19 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) := TopologyByExample.SuslinDoubleArrow.Conditional.firstCountableTopology
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ≤ Cardinal.continuum :=
  propLogic15 _ _ _ _ (fact0 branchAxiom1) (fact5 branchAxiom1) (fact21 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum :=
  propLogic0 _ _ _ (fact22 branchAxiom1) (fact23 branchAxiom1) («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum := TopologyByExample.franklinRajagopalan_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum :=
  propLogic16 _ _ (fact25 branchAxiom1) («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum :=
  propLogic2 _ _ _ (fact24 branchAxiom1) (fact26 branchAxiom1) («conditional_rule.sum-cardinality-at-most-c» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) :=
  propLogic19 _ _ _ _ (fact0 branchAxiom1) (fact5 branchAxiom1) (fact22 branchAxiom1) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)) (h3 := h3))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space :=
  propLogic19 _ _ _ _ (fact1 branchAxiom1) (fact6 branchAxiom1) (fact23 branchAxiom1) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (h3 := h3))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ (fact28 branchAxiom1) (fact29 branchAxiom1) («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan := TopologyByExample.franklinRajagopalan_weightAtMostContinuum
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan :=
  propLogic20 _ _ _ _ (fact9 branchAxiom1) (fact8 branchAxiom1) (fact31 branchAxiom1) («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic2 _ _ _ (fact30 branchAxiom1) (fact32 branchAxiom1) («conditional_rule.sum-weight-at-most-c» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic9 _ _ (fact34 branchAxiom1) («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic10 _ _ (fact35 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ (fact36 branchAxiom1) («conditional_rule.sum-metrizable» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := TopologyByExample.SuslinDoubleArrow.Conditional.countableChainCondition
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.separableSpace
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact39 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ _ (fact38 branchAxiom1) (fact40 branchAxiom1) («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact42 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic16 _ _ (fact43 branchAxiom1) («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ _ (fact41 branchAxiom1) (fact44 branchAxiom1) («conditional_rule.sum-countable-chain-condition» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ (fact47 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic21 _ _ _ (fact48 branchAxiom1) (fact49 branchAxiom1) (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic22 _ _ _ (fact46 branchAxiom1) (fact50 branchAxiom1) («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(FirstCountableTopology (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ (fact51 branchAxiom1) («conditional_rule.sum-first-countable» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_radial
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic10 _ _ (fact53 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(FrechetUrysohnSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ (fact54 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_countableTightness
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SequentialSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic8 _ _ (fact56 branchAxiom1) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SequentialSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ (fact57 branchAxiom1) («conditional_rule.sum-sequential» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CountablyTightSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ (fact56 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.RadialSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ (fact53 branchAxiom1) («conditional_rule.sum-radial» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1), @OrderTopology (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) _ o.toPreorder := TopologyByExample.SuslinDoubleArrow.Conditional.exists_linearOrder_orderTopology
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) := by
  first
  | infer_instance
  |
    have h88 : (∃ o : LinearOrder (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1), @OrderTopology (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) _ o.toPreorder) → (CountablyCompactSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)) → (SeqCompactSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1
      intro h1 h2
      let : CountablyCompactSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1))
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1))
    have h85 : SeqCompactSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) := propLogic17 (CountablyCompactSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1), @OrderTopology (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) _ o.toPreorder) (SeqCompactSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)) (fact61 branchAxiom1) (fact62 branchAxiom1) h88
    exact h85
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic6 _ _ _ _ (fact1 branchAxiom1) (fact6 branchAxiom1) (fact64 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ (fact63 branchAxiom1) (fact65 branchAxiom1) («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic3 _ _ (fact47 branchAxiom1) (fun _ ↦ «conditional_rule.one-point-compactification-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic2 _ _ _ (fact66 branchAxiom1) (fact67 branchAxiom1) («conditional_rule.sum-sequentially-compact» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite TopologyByExample.FranklinRajagopalan) :=
  propLogic8 _ _ (fact49 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinRajagopalan :=
  propLogic23 _ _ _ (fact47 branchAxiom1) (fact69 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinRajagopalan)) (h2 := h2))
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan :=
  propLogic3 _ _ (fact70 branchAxiom1) (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic24 _ _ _ (fact71 branchAxiom1) («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) := TopologyByExample.SuslinDoubleArrow.Conditional.perfectlyNormalSpace
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) :=
  propLogic3 _ _ (fact73 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)) :=
  propLogic25 _ _ (fact74 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) :=
  propLogic25 _ _ (fact23 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic26 _ _ _ (fact75 branchAxiom1) (fact76 branchAxiom1) («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic27 _ _ _ (fact10 branchAxiom1) (fact67 branchAxiom1) (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic28 _ _ _ (fact77 branchAxiom1) (fact78 branchAxiom1) («conditional_rule.sum-contains-beta-nat» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PerfectlyNormalSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ (fact35 branchAxiom1) («conditional_rule.sum-perfectly-normal» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ParacompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic21 _ _ _ (fact48 branchAxiom1) (fact49 branchAxiom1) (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic9 _ _ (fact81 branchAxiom1) («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ (fact82 branchAxiom1) («conditional_rule.sum-hereditarily-paracompact» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompletelyNormalSpace ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ (fact84 branchAxiom1) («conditional_rule.sum-completely-normal» (X := (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompletelyNormalSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ (fact85 branchAxiom1) («conditional_rule.sum-completely-normal» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic8 _ _ (fact56 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ (fact87 branchAxiom1) («conditional_rule.sum-hereditarily-separable» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinDoubleArrow.Conditional.not_scatteredSpace
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic12 _ _ _ (fact89 branchAxiom1) («conditional_rule.sum-scattered» (X := (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ (fact90 branchAxiom1) («conditional_rule.sum-scattered» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ZeroDimensionalSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) := TopologyByExample.SuslinDoubleArrow.Conditional.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ParacompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic4 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space :=
  propLogic65 _ _ _ _ (fact93 branchAxiom1) (fact6 branchAxiom1) (fact64 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ZeroDimensionalSpace ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ (fact92 branchAxiom1) (fact94 branchAxiom1) («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ (fact96 branchAxiom1) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic88 _ _ _ _ (fact8 branchAxiom1) (fact97 branchAxiom1) (fact9 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ZeroDimensionalSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic89 _ _ _ (fact98 branchAxiom1) (fact9 branchAxiom1) («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ZeroDimensionalSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic2 _ _ _ (fact95 branchAxiom1) (fact99 branchAxiom1) («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic21 _ _ _ (fact47 branchAxiom1) (fact69 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ExtremallyDisconnected TopologyByExample.FranklinRajagopalan) :=
  propLogic32 _ _ _ (fact8 branchAxiom1) (fact101 branchAxiom1) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ExtremallyDisconnected TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic9 _ _ (fact102 branchAxiom1) («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ExtremallyDisconnected (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ (fact103 branchAxiom1) («conditional_rule.sum-extremally-disconnected» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic33 _ _ _ _ (fact8 branchAxiom1) (fact9 branchAxiom1) («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.FSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic34 _ _ _ _ (fact105 branchAxiom1) (fact44 branchAxiom1) (fact103 branchAxiom1) (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h3 := h3))
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.FSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ (fact106 branchAxiom1) («conditional_rule.sum-f-space» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact108 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) := by
  have h165 : (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactFranklinRajagopalan
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)
  have h164 : ¬(∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) := propLogic10 (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) (fact53 branchAxiom1) h165
  exact h164
@[nolint unusedArguments]
theorem fact109 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(∃ o : LinearOrder (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder) :=
  propLogic35 _ _ _ _ _ (fact2 branchAxiom1) (fact3 branchAxiom1) (fact108 branchAxiom1) («conditional_rule.sum-linearly-orderable-compact» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact110 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
@[nolint unusedArguments]
theorem fact111 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic16 _ _ (fact110 branchAxiom1) («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact112 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Countable TopologyByExample.FranklinRajagopalan) :=
  propLogic10 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact113 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Countable TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic36 _ _ (fact112 branchAxiom1) («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact114 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic37 _ _ _ (fact111 branchAxiom1) (fact113 branchAxiom1) (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact115 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.DyadicSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ (fact114 branchAxiom1) («conditional_rule.sum-dyadic» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact116 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic38 _ _ _ (fact44 branchAxiom1) (fact36 branchAxiom1) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h2 := h2))
@[nolint unusedArguments]
theorem fact117 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ (fact116 branchAxiom1) («conditional_rule.sum-eberlein-compact» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact118 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic10 _ _ (fact54 branchAxiom1) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact119 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ (fact118 branchAxiom1) («conditional_rule.sum-corson-compact» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact120 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PreconnectedSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  have h187 : Nonempty (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) := TopologyByExample.SuslinDoubleArrow.Conditional.nonempty
  let : Nonempty (TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) := h187
  have _h186 : Nonempty ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) := inferInstance
  have _h188 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic39 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
end conditionalProof3
open conditionalProof3 in
theorem conditionalWitness3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (CompactSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (T2Space (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(Finite (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Countable (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (Cardinal.mk (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologicalSpace.SeparableSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (∀ S : Set (Set (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(FrechetUrysohnSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(SequentialSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountablyTightSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.RadialSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (SeqCompactSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PerfectlyNormalSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(CompletelyNormalSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (ZeroDimensionalSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(ExtremallyDisconnected (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.SuslinDoubleArrow.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) :=
  ⟨(fact4 branchAxiom1), (fact11 branchAxiom1), (fact16 branchAxiom1), (fact20 branchAxiom1), (fact27 branchAxiom1), (fact33 branchAxiom1), (fact37 branchAxiom1), (fact19 branchAxiom1), (fact45 branchAxiom1), (fact52 branchAxiom1), (fact55 branchAxiom1), (fact58 branchAxiom1), (fact59 branchAxiom1), (fact60 branchAxiom1), (fact68 branchAxiom1), (fact72 branchAxiom1), (fact79 branchAxiom1), (fact80 branchAxiom1), (fact83 branchAxiom1), (fact86 branchAxiom1), (fact88 branchAxiom1), (fact91 branchAxiom1), (fact100 branchAxiom1), (fact104 branchAxiom1), (fact107 branchAxiom1), (fact109 branchAxiom1), (fact115 branchAxiom1), (fact117 branchAxiom1), (fact119 branchAxiom1), (fact120 branchAxiom1)⟩

namespace conditionalProof6
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic3 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic5 _ _ _ (fact5 branchAxiom1) (fact6 branchAxiom1) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic3 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic3 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic3 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.RealcompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic6 _ _ _ _ (fact7 branchAxiom1) (fact10 branchAxiom1) (fact12 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact13 branchAxiom1) (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ (fact14 branchAxiom1) (fact15 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic37 _ _ _ (fact15 branchAxiom1) (fact17 branchAxiom1) (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ (fact18 branchAxiom1) («conditional_rule.sum-finite» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_separableSpace
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic12 _ _ _ (fact20 branchAxiom1) («conditional_rule.sum-separable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Countable ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic10 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic14 _ _ _ (fact23 branchAxiom1) (fact3 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ≤ Cardinal.continuum :=
  propLogic15 _ _ _ _ (fact0 branchAxiom1) (fact14 branchAxiom1) (fact24 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum :=
  propLogic0 _ _ _ (fact25 branchAxiom1) (fact26 branchAxiom1) («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact24 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic17 _ _ _ (fact29 branchAxiom1) (fact23 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : HereditarilyLindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic5 _ _ _ (fact12 branchAxiom1) (fact3 branchAxiom1) (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact31 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic18 _ _ _ _ _ (fact0 branchAxiom1) (fact14 branchAxiom1) (fact30 branchAxiom1) (fact32 branchAxiom1) (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (h4 := h4))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space :=
  propLogic19 _ _ _ _ (fact1 branchAxiom1) (fact15 branchAxiom1) (fact26 branchAxiom1) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (h3 := h3))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ (fact33 branchAxiom1) (fact34 branchAxiom1) («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic30 _ _ _ (fact1 branchAxiom1) (fact17 branchAxiom1) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ (fact36 branchAxiom1) («conditional_rule.sum-metrizable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.separableSpace
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact38 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ _ (fact32 branchAxiom1) (fact39 branchAxiom1) («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic10 _ _ (fact41 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(FirstCountableTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ (fact42 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(FrechetUrysohnSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ (fact41 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SequentialSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ (fact29 branchAxiom1) (fact45 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic3 _ _ (fact29 branchAxiom1) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic3 _ _ (fact45 branchAxiom1) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyTightSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ (fact47 branchAxiom1) (fact48 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic57 _ _ _ (fact48 branchAxiom1) (fact41 branchAxiom1) (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ (fact50 branchAxiom1) («conditional_rule.sum-radial» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic6 _ _ _ _ (fact1 branchAxiom1) (fact15 branchAxiom1) (fact52 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ (fact30 branchAxiom1) (fact53 branchAxiom1) («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space :=
  propLogic23 _ _ _ (fact53 branchAxiom1) (fact18 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic84 _ _ _ (fact55 branchAxiom1) («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic25 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) :=
  propLogic25 _ _ (fact26 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic26 _ _ _ (fact57 branchAxiom1) (fact58 branchAxiom1) («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic8 _ _ (fact60 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PerfectlyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ (fact61 branchAxiom1) («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic37 _ _ _ (fact15 branchAxiom1) (fact60 branchAxiom1) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ (fact63 branchAxiom1) («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompletelyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ (fact60 branchAxiom1) («conditional_rule.sum-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ (fact66 branchAxiom1) («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_locallyConnectedSpace
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic10 _ _ (fact69 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic30 _ _ _ (fact68 branchAxiom1) (fact70 branchAxiom1) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic31 _ _ _ (fact9 branchAxiom1) (fact71 branchAxiom1) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic12 _ _ _ (fact72 branchAxiom1) («conditional_rule.sum-scattered» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic10 _ _ (fact20 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic10 _ _ (fact74 branchAxiom1) (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic30 _ _ _ (fact68 branchAxiom1) (fact75 branchAxiom1) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic12 _ _ _ (fact76 branchAxiom1) («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic50 _ _ _ _ _ (fact1 branchAxiom1) (fact15 branchAxiom1) (fact18 branchAxiom1) (fact58 branchAxiom1) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)) (h4 := h4))
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ExtremallyDisconnected TopologyByExample.FranklinCompact.Space) :=
  propLogic10 _ _ (fact78 branchAxiom1) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ExtremallyDisconnected ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ (fact79 branchAxiom1) («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.FSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ (fact78 branchAxiom1) («conditional_rule.sum-f-space» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) := by
  have h135 : (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinCompact.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)
  have h134 : ¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) := propLogic8 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) (fact60 branchAxiom1) h135
  exact h134
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(∃ o : LinearOrder ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder) :=
  propLogic42 _ _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact82 branchAxiom1) («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ (fact17 branchAxiom1) («conditional_rule.sum-dyadic» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic38 _ _ _ (fact39 branchAxiom1) (fact36 branchAxiom1) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2))
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ (fact85 branchAxiom1) («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic10 _ _ (fact41 branchAxiom1) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ (fact87 branchAxiom1) («conditional_rule.sum-corson-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PreconnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  have _h148 : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
  have _h149 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
end conditionalProof6
open conditionalProof6 in
theorem conditionalWitness6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (CompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (T2Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(Finite ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) :=
  ⟨(fact2 branchAxiom1), (fact16 branchAxiom1), (fact19 branchAxiom1), (fact22 branchAxiom1), (fact27 branchAxiom1), (fact35 branchAxiom1), (fact37 branchAxiom1), (fact21 branchAxiom1), (fact40 branchAxiom1), (fact43 branchAxiom1), (fact44 branchAxiom1), (fact46 branchAxiom1), (fact49 branchAxiom1), (fact51 branchAxiom1), (fact54 branchAxiom1), (fact56 branchAxiom1), (fact59 branchAxiom1), (fact62 branchAxiom1), (fact64 branchAxiom1), (fact65 branchAxiom1), (fact67 branchAxiom1), (fact73 branchAxiom1), (fact77 branchAxiom1), (fact80 branchAxiom1), (fact81 branchAxiom1), (fact83 branchAxiom1), (fact84 branchAxiom1), (fact86 branchAxiom1), (fact88 branchAxiom1), (fact89 branchAxiom1)⟩

namespace conditionalProof19
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic1 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace := by let := TopologyByExample.TodorcevicStrongSSpace.locallyCompactSpace branchAxiom1; infer_instance
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic7 _ _ _ (fact1 branchAxiom1) (fact2 branchAxiom1) («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_lindelofSpace
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic8 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic9 _ _ (fact5 branchAxiom1) («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Finite TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic10 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_countable
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic36 _ _ (fact8 branchAxiom1) («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.TodorcevicStrongSSpace ≤ Cardinal.continuum := TopologyByExample.todorcevicStrongS_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.OnePointTodorcevicStrongS ≤ Cardinal.continuum :=
  propLogic16 _ _ (fact10 branchAxiom1) («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.todorcevicStrongS_weightAtMostContinuum branchAxiom1
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic20 _ _ _ _ (fact2 branchAxiom1) (fact1 branchAxiom1) (fact12 branchAxiom1) («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic3 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic22 _ _ _ (fact14 branchAxiom1) (fact4 branchAxiom1) («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic8 _ _ (fact15 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.separableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ (fact17 branchAxiom1) («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact17 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic16 _ _ (fact19 branchAxiom1) («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS := TopologyByExample.onePoint_todorcevicStrongS_frechetUrysohn branchAxiom1
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SequentialSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.todorcevicStrongS_hereditarilySeparable branchAxiom1
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ (fact23 branchAxiom1) («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic3 _ _ (fact24 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.firstCountableTopology
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SeqCompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic68 _ _ (fact27 branchAxiom1) («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic4 _ _ (fact27 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_fullyT4Space branchAxiom1
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic10 _ _ (fact30 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic21 _ _ _ (fact29 branchAxiom1) (fact31 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicStrongSSpace :=
  propLogic45 _ _ _ (fact14 branchAxiom1) (fact32 branchAxiom1) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace)) (h2 := h2))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic3 _ _ (fact33 branchAxiom1) (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic3 _ _ (fact35 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic70 _ _ _ _ (fact36 branchAxiom1) (fact1 branchAxiom1) (fact2 branchAxiom1) («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic25 _ _ (fact37 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic30 _ _ _ (fact39 branchAxiom1) (fact15 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic71 _ _ _ (fact17 branchAxiom1) (fact4 branchAxiom1) (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ParacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic8 _ _ (fact41 branchAxiom1) (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic9 _ _ (fact42 branchAxiom1) («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.scatteredSpace
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ (fact44 branchAxiom1) («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.zeroDimensionalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic89 _ _ _ (fact46 branchAxiom1) (fact2 branchAxiom1) («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ExtremallyDisconnected TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic32 _ _ _ (fact1 branchAxiom1) (fact32 branchAxiom1) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ExtremallyDisconnected TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic9 _ _ (fact48 branchAxiom1) («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic33 _ _ _ _ (fact1 branchAxiom1) (fact2 branchAxiom1) («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic34 _ _ _ _ (fact50 branchAxiom1) (fact20 branchAxiom1) (fact49 branchAxiom1) (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (h3 := h3))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) := by
  have h78 : (∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) := by
    clear * -
    let X : Type _ := TopologyByExample.OnePointTodorcevicStrongS
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)
  have h77 : ¬(∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) := propLogic57 (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) (fact20 branchAxiom1) (fact15 branchAxiom1) h78
  exact h77
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.DyadicSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic37 _ _ _ (fact45 branchAxiom1) (fact9 branchAxiom1) (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic38 _ _ _ (fact20 branchAxiom1) (fact16 branchAxiom1) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (h2 := h2))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic32 _ _ _ (fact18 branchAxiom1) (fact16 branchAxiom1) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ (fact14 branchAxiom1) («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TotallyDisconnectedSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic60 _ _ _ (fact45 branchAxiom1) (fact56 branchAxiom1) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic137 _ _ _ _ _ (fact1 branchAxiom1) (fact44 branchAxiom1) (fact27 branchAxiom1) (fact8 branchAxiom1) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(DiscreteTopology TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic102 _ _ (fact58 branchAxiom1) («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PreconnectedSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic32 _ _ _ (fact57 branchAxiom1) (fact59 branchAxiom1) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
end conditionalProof19
open conditionalProof19 in
theorem conditionalWitness19 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (CompactSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (T2Space TopologyByExample.OnePointTodorcevicStrongS) ∧ (¬(Finite TopologyByExample.OnePointTodorcevicStrongS)) ∧ (¬(Countable TopologyByExample.OnePointTodorcevicStrongS)) ∧ (Cardinal.mk TopologyByExample.OnePointTodorcevicStrongS ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.OnePointTodorcevicStrongS) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)) ∧ (FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (SequentialSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (SeqCompactSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OnePointTodorcevicStrongS) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.OnePointTodorcevicStrongS)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OnePointTodorcevicStrongS)) ∧ (CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (ZeroDimensionalSpace TopologyByExample.OnePointTodorcevicStrongS) ∧ (¬(ExtremallyDisconnected TopologyByExample.OnePointTodorcevicStrongS)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.OnePointTodorcevicStrongS)) ∧ (¬(∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.OnePointTodorcevicStrongS)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.OnePointTodorcevicStrongS)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.OnePointTodorcevicStrongS)) ∧ (¬(PreconnectedSpace TopologyByExample.OnePointTodorcevicStrongS)) :=
  ⟨(fact0 branchAxiom1), (fact3 branchAxiom1), (fact7 branchAxiom1), (fact9 branchAxiom1), (fact11 branchAxiom1), (fact13 branchAxiom1), (fact16 branchAxiom1), (fact18 branchAxiom1), (fact20 branchAxiom1), (fact15 branchAxiom1), (fact21 branchAxiom1), (fact22 branchAxiom1), (fact25 branchAxiom1), (fact26 branchAxiom1), (fact28 branchAxiom1), (fact34 branchAxiom1), (fact38 branchAxiom1), (fact40 branchAxiom1), (fact43 branchAxiom1), (fact37 branchAxiom1), (fact24 branchAxiom1), (fact45 branchAxiom1), (fact47 branchAxiom1), (fact49 branchAxiom1), (fact51 branchAxiom1), (fact52 branchAxiom1), (fact53 branchAxiom1), (fact54 branchAxiom1), (fact55 branchAxiom1), (fact60 branchAxiom1)⟩

namespace conditionalProof20
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic1 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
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
  propLogic3 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace (ℕ → Bool) :=
  propLogic52 _ _ (fact2 branchAxiom1) («conditional_rule.countable-power-compact» (X := (Bool)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace := by let := TopologyByExample.TodorcevicStrongSSpace.locallyCompactSpace branchAxiom1; infer_instance
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic7 _ _ _ (fact5 branchAxiom1) (fact6 branchAxiom1) («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space Bool :=
  propLogic4 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space (ℕ → Bool) :=
  propLogic52 _ _ (fact10 branchAxiom1) («conditional_rule.countable-power-t2» (X := (Bool)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ (fact7 branchAxiom1) (fact11 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Finite (ℕ → Bool)) :=
  propLogic8 _ _ (fact13 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Finite ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic11 _ _ _ (fact14 branchAxiom1) («conditional_rule.sum-finite» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic3 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ (fact16 branchAxiom1) («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space Bool :=
  propLogic3 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space (ℕ → Bool) :=
  propLogic52 _ _ (fact18 branchAxiom1) («conditional_rule.countable-power-t1» (X := (Bool)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ (fact17 branchAxiom1) (fact19 branchAxiom1) («conditional_rule.sum-t1» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic33 _ _ _ _ (fact5 branchAxiom1) (fact6 branchAxiom1) («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)))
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
    have h41 : CompletelyNormalSpace (ℕ → Bool) := propLogic3 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (fact22 branchAxiom1) h42
    exact h41
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace (ℕ → Bool) :=
  propLogic4 _ _ (fact23 branchAxiom1) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ (fact21 branchAxiom1) (fact24 branchAxiom1) («conditional_rule.sum-normal» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_lindelofSpace
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic22 _ _ _ (fact16 branchAxiom1) (fact27 branchAxiom1) («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic30 _ _ _ (fact26 branchAxiom1) (fact28 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic13 _ _ _ (fact29 branchAxiom1) («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic124 _ _ _ _ (fact20 branchAxiom1) (fact25 branchAxiom1) (fact30 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.TodorcevicStrongSSpace ≤ Cardinal.continuum := TopologyByExample.todorcevicStrongS_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.OnePointTodorcevicStrongS ≤ Cardinal.continuum :=
  propLogic16 _ _ (fact32 branchAxiom1) («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic3 _ _ (fact34 branchAxiom1) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) ≤ Cardinal.continuum :=
  propLogic2 _ _ _ (fact33 branchAxiom1) (fact35 branchAxiom1) («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.todorcevicStrongS_weightAtMostContinuum branchAxiom1
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic20 _ _ _ _ (fact6 branchAxiom1) (fact5 branchAxiom1) (fact37 branchAxiom1) («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SecondCountableTopology Bool :=
  propLogic4 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic4 _ _ (fact39 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic4 _ _ (fact40 branchAxiom1) (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ (fact38 branchAxiom1) (fact41 branchAxiom1) («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic8 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic13 _ _ _ (fact43 branchAxiom1) («conditional_rule.sum-metrizable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.separableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ (fact45 branchAxiom1) («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace Bool :=
  propLogic4 _ _ (fact39 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic52 _ _ (fact47 branchAxiom1) («conditional_rule.countable-power-separable» (X := (Bool)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ (fact46 branchAxiom1) (fact48 branchAxiom1) («conditional_rule.sum-separable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact45 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic16 _ _ (fact50 branchAxiom1) («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact48 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ S : Set (Set ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ _ (fact51 branchAxiom1) (fact52 branchAxiom1) («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(FirstCountableTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic13 _ _ _ (fact28 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS := TopologyByExample.onePoint_todorcevicStrongS_frechetUrysohn branchAxiom1
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology Bool :=
  propLogic3 _ _ (fact39 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology (ℕ → Bool) :=
  propLogic52 _ _ (fact56 branchAxiom1) («conditional_rule.countable-power-first-countable» (X := (Bool)))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace (ℕ → Bool) :=
  propLogic4 _ _ (fact57 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ (fact55 branchAxiom1) (fact58 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SequentialSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 _ _ (fact55 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SequentialSpace (ℕ → Bool) :=
  propLogic4 _ _ (fact58 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SequentialSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ (fact60 branchAxiom1) (fact61 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.todorcevicStrongS_hereditarilySeparable branchAxiom1
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ (fact63 branchAxiom1) («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic3 _ _ (fact64 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SecondCountableTopology (ℕ → Bool) :=
  propLogic52 _ _ (fact39 branchAxiom1) («conditional_rule.countable-power-second-countable» (X := (Bool)))
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic3 _ _ (fact66 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic3 _ _ (fact67 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ (fact65 branchAxiom1) (fact68 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 _ _ (fact55 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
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
    have h121 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic4 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) (fact22 branchAxiom1) h122
    exact h121
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.RadialSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ (fact70 branchAxiom1) (fact71 branchAxiom1) («conditional_rule.sum-radial» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.firstCountableTopology
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SeqCompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic68 _ _ (fact73 branchAxiom1) («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Countable Bool :=
  propLogic3 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SeqCompactSpace Bool :=
  propLogic60 _ _ _ (fact2 branchAxiom1) (fact75 branchAxiom1) (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)))
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SeqCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ (fact76 branchAxiom1) («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SeqCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ (fact74 branchAxiom1) (fact77 branchAxiom1) («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic23 _ _ _ (fact77 branchAxiom1) (fact14 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic24 _ _ _ (fact79 branchAxiom1) («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic3 _ _ (fact81 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic70 _ _ _ _ (fact82 branchAxiom1) (fact5 branchAxiom1) (fact6 branchAxiom1) («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic25 _ _ (fact83 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic25 _ _ (fact23 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic28 _ _ _ (fact84 branchAxiom1) (fact85 branchAxiom1) («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic71 _ _ _ (fact45 branchAxiom1) (fact27 branchAxiom1) (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ParacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic8 _ _ (fact87 branchAxiom1) (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic9 _ _ (fact88 branchAxiom1) («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic13 _ _ _ (fact89 branchAxiom1) («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ (fact83 branchAxiom1) (fact23 branchAxiom1) («conditional_rule.sum-completely-normal» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ (fact64 branchAxiom1) (fact67 branchAxiom1) («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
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
  propLogic64 _ _ (fact93 branchAxiom1) («conditional_rule.countable-power-scattered» (X := (Bool)))
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic11 _ _ _ (fact94 branchAxiom1) («conditional_rule.sum-scattered» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.zeroDimensionalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic89 _ _ _ (fact96 branchAxiom1) (fact6 branchAxiom1) («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic52 _ _ (fact98 branchAxiom1) («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ (fact97 branchAxiom1) (fact99 branchAxiom1) («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic21 _ _ _ (fact77 branchAxiom1) (fact14 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic32 _ _ _ (fact11 branchAxiom1) (fact101 branchAxiom1) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ExtremallyDisconnected ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic11 _ _ _ (fact102 branchAxiom1) («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace Bool :=
  propLogic3 _ _ (fact98 branchAxiom1) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic52 _ _ (fact104 branchAxiom1) («conditional_rule.countable-power-completely-regular» (X := (Bool)))
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic66 _ _ _ _ (fact105 branchAxiom1) (fact11 branchAxiom1) (fact79 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic11 _ _ _ (fact106 branchAxiom1) («conditional_rule.sum-f-space» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact108 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) := by
  have h190 : (∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) := by
    clear * -
    let X : Type _ := TopologyByExample.OnePointTodorcevicStrongS
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)
  have h189 : ¬(∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) := propLogic57 (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) (fact51 branchAxiom1) (fact28 branchAxiom1) h190
  exact h189
@[nolint unusedArguments]
theorem fact109 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(∃ o : LinearOrder ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic80 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact108 branchAxiom1) («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact110 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.scatteredSpace
@[nolint unusedArguments]
theorem fact111 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ (fact110 branchAxiom1) («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact112 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_countable
@[nolint unusedArguments]
theorem fact113 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic36 _ _ (fact112 branchAxiom1) («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact114 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.DyadicSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic37 _ _ _ (fact111 branchAxiom1) (fact113 branchAxiom1) (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
@[nolint unusedArguments]
theorem fact115 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic13 _ _ _ (fact114 branchAxiom1) («conditional_rule.sum-dyadic» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact116 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic38 _ _ _ (fact51 branchAxiom1) (fact43 branchAxiom1) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (h2 := h2))
@[nolint unusedArguments]
theorem fact117 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic13 _ _ _ (fact116 branchAxiom1) («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact118 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic32 _ _ _ (fact46 branchAxiom1) (fact43 branchAxiom1) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.OnePointTodorcevicStrongS)))
@[nolint unusedArguments]
theorem fact119 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  propLogic13 _ _ _ (fact118 branchAxiom1) («conditional_rule.sum-corson-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact120 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PreconnectedSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) :=
  have _h209 : Nonempty TopologyByExample.OnePointTodorcevicStrongS := inferInstance
  have _h210 : Nonempty (ℕ → Bool) := inferInstance
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (ℕ → Bool)))
end conditionalProof20
open conditionalProof20 in
theorem conditionalWitness20 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (CompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (T2Space ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (¬(Finite ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (¬(Countable ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (Cardinal.mk ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (∀ S : Set (Set ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (SequentialSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (SeqCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (CompletelyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (ℕ → Bool)))) :=
  ⟨(fact4 branchAxiom1), (fact12 branchAxiom1), (fact15 branchAxiom1), (fact31 branchAxiom1), (fact36 branchAxiom1), (fact42 branchAxiom1), (fact44 branchAxiom1), (fact49 branchAxiom1), (fact53 branchAxiom1), (fact54 branchAxiom1), (fact59 branchAxiom1), (fact62 branchAxiom1), (fact69 branchAxiom1), (fact72 branchAxiom1), (fact78 branchAxiom1), (fact80 branchAxiom1), (fact86 branchAxiom1), (fact30 branchAxiom1), (fact90 branchAxiom1), (fact91 branchAxiom1), (fact92 branchAxiom1), (fact95 branchAxiom1), (fact100 branchAxiom1), (fact103 branchAxiom1), (fact107 branchAxiom1), (fact109 branchAxiom1), (fact115 branchAxiom1), (fact117 branchAxiom1), (fact119 branchAxiom1), (fact120 branchAxiom1)⟩

namespace conditionalProof28
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1) := TopologyByExample.CHCompactSSpace.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.CHCompactSSpace.Space branchAxiom1) := TopologyByExample.CHCompactSSpace.t2Space
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) := TopologyByExample.CHCompactSSpace.not_scatteredSpace
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Countable (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) :=
  propLogic86 _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact2 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Finite (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) :=
  propLogic8 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.CHCompactSSpace.Space branchAxiom1) := TopologyByExample.CHCompactSSpace.firstCountableTopology
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.CHCompactSSpace.Space branchAxiom1) ≤ Cardinal.continuum :=
  propLogic15 _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact5 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.CHCompactSSpace.Space branchAxiom1) :=
  propLogic19 _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact6 branchAxiom1) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) (h3 := h3))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) := TopologyByExample.CHCompactSSpace.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) :=
  propLogic8 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) :=
  propLogic10 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1) := TopologyByExample.CHCompactSSpace.hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1) :=
  propLogic4 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∀ S : Set (Set (TopologyByExample.CHCompactSSpace.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : FrechetUrysohnSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1) :=
  propLogic4 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : SequentialSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1) :=
  propLogic4 _ _ (fact14 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1) :=
  propLogic3 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.RadialSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1) :=
  propLogic4 _ _ (fact14 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : CountablyCompactSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : SeqCompactSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1) :=
  propLogic17 _ _ _ (fact15 branchAxiom1) (fact18 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T1Space (TopologyByExample.CHCompactSSpace.Space branchAxiom1) :=
  propLogic3 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(DiscreteTopology (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) :=
  propLogic10 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) :=
  propLogic21 _ _ _ (fact14 branchAxiom1) (fact21 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.CHCompactSSpace.Space branchAxiom1) :=
  propLogic45 _ _ _ (fact20 branchAxiom1) (fact22 branchAxiom1) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) :=
  propLogic25 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) :=
  propLogic37 _ _ _ (fact1 branchAxiom1) (fact8 branchAxiom1) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1) := TopologyByExample.CHCompactSSpace.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ExtremallyDisconnected (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) :=
  propLogic32 _ _ _ (fact1 branchAxiom1) (fact22 branchAxiom1) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.FSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) :=
  propLogic50 _ _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact4 branchAxiom1) (fact24 branchAxiom1) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) (h4 := h4))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(∃ o : LinearOrder (TopologyByExample.CHCompactSSpace.Space branchAxiom1), @OrderTopology (TopologyByExample.CHCompactSSpace.Space branchAxiom1) _ o.toPreorder) := by
  have h46 : (∃ o : LinearOrder (TopologyByExample.CHCompactSSpace.Space branchAxiom1), @OrderTopology (TopologyByExample.CHCompactSSpace.Space branchAxiom1) _ o.toPreorder) → (CompletelyNormalSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.CHCompactSSpace.Space branchAxiom1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1))
  have h45 : ¬(∃ o : LinearOrder (TopologyByExample.CHCompactSSpace.Space branchAxiom1), @OrderTopology (TopologyByExample.CHCompactSSpace.Space branchAxiom1) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.CHCompactSSpace.Space branchAxiom1), @OrderTopology (TopologyByExample.CHCompactSSpace.Space branchAxiom1) _ o.toPreorder) (fact8 branchAxiom1) h46
  exact h45
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) :=
  propLogic31 _ _ _ (fact5 branchAxiom1) (fact10 branchAxiom1) (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) :=
  propLogic38 _ _ _ (fact13 branchAxiom1) (fact10 branchAxiom1) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) :=
  propLogic32 _ _ _ (fact12 branchAxiom1) (fact10 branchAxiom1) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.CHCompactSSpace.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PreconnectedSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) := TopologyByExample.CHCompactSSpace.not_preconnectedSpace
end conditionalProof28
open conditionalProof28 in
theorem conditionalWitness28 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : (CompactSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) ∧ (T2Space (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) ∧ (¬(Finite (TopologyByExample.CHCompactSSpace.Space branchAxiom1))) ∧ (¬(Countable (TopologyByExample.CHCompactSSpace.Space branchAxiom1))) ∧ (Cardinal.mk (TopologyByExample.CHCompactSSpace.Space branchAxiom1) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) ∧ (∀ S : Set (Set (TopologyByExample.CHCompactSSpace.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) ∧ (FrechetUrysohnSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) ∧ (SequentialSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) ∧ (TopologyByExample.RadialSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) ∧ (SeqCompactSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.CHCompactSSpace.Space branchAxiom1))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1))) ∧ (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1))) ∧ (ZeroDimensionalSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1)) ∧ (¬(ExtremallyDisconnected (TopologyByExample.CHCompactSSpace.Space branchAxiom1))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.CHCompactSSpace.Space branchAxiom1), @OrderTopology (TopologyByExample.CHCompactSSpace.Space branchAxiom1) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1))) ∧ (¬(PreconnectedSpace (TopologyByExample.CHCompactSSpace.Space branchAxiom1))) :=
  ⟨(fact0 branchAxiom1), (fact1 branchAxiom1), (fact4 branchAxiom1), (fact3 branchAxiom1), (fact6 branchAxiom1), (fact7 branchAxiom1), (fact10 branchAxiom1), (fact12 branchAxiom1), (fact13 branchAxiom1), (fact5 branchAxiom1), (fact14 branchAxiom1), (fact15 branchAxiom1), (fact16 branchAxiom1), (fact17 branchAxiom1), (fact19 branchAxiom1), (fact23 branchAxiom1), (fact24 branchAxiom1), (fact9 branchAxiom1), (fact25 branchAxiom1), (fact8 branchAxiom1), (fact11 branchAxiom1), (fact2 branchAxiom1), (fact26 branchAxiom1), (fact27 branchAxiom1), (fact28 branchAxiom1), (fact29 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1), (fact32 branchAxiom1), (fact33 branchAxiom1)⟩

namespace conditionalProof40
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1) := TopologyByExample.ConnectedFedorchukDuplicate.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1) := TopologyByExample.ConnectedFedorchukDuplicate.t2Space
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) := TopologyByExample.ConnectedFedorchukDuplicate.not_weightAtMostContinuum
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic10 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic10 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConnectedFedorchukDuplicate.not_ccc
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic8 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic10 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.ConnectedFedorchukDuplicate.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic55 _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact8 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic8 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1) :=
  propLogic3 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) := TopologyByExample.ConnectedFedorchukDuplicate.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1) :=
  propLogic23 _ _ _ (fact11 branchAxiom1) (fact12 branchAxiom1) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) := TopologyByExample.ConnectedFedorchukDuplicate.not_zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic10 _ _ (fact14 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic71 _ _ _ (fact13 branchAxiom1) (fact15 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic37 _ _ _ (fact13 branchAxiom1) (fact15 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1) := TopologyByExample.ConnectedFedorchukDuplicate.countablyTightSpace
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic76 _ _ _ (fact4 branchAxiom1) (fact12 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic93 _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact19 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1) := TopologyByExample.ConnectedFedorchukDuplicate.completelyNormalSpace
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic25 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic30 _ _ _ (fact23 branchAxiom1) (fact9 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic61 _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact16 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic10 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic118 _ _ _ _ (fact27 branchAxiom1) (fact1 branchAxiom1) (fact14 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic127 _ _ _ _ (fact1 branchAxiom1) (fact29 branchAxiom1) (fact14 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic8 _ _ (fact30 branchAxiom1) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic31 _ _ _ (fact1 branchAxiom1) (fact31 branchAxiom1) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic50 _ _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact4 branchAxiom1) (fact22 branchAxiom1) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) (h4 := h4))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1), @OrderTopology (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1) _ o.toPreorder) := by
  have h52 : (∃ o : LinearOrder (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1), @OrderTopology (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) → (FirstCountableTopology (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))
  have h51 : ¬(∃ o : LinearOrder (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1), @OrderTopology (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1) _ o.toPreorder) := propLogic57 (TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1), @OrderTopology (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1) _ o.toPreorder) (fact18 branchAxiom1) (fact9 branchAxiom1) h52
  exact h51
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic8 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic10 _ _ (fact16 branchAxiom1) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) :=
  propLogic8 _ _ (fact36 branchAxiom1) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) := TopologyByExample.ConnectedFedorchukDuplicate.not_preconnectedSpace
end conditionalProof40
open conditionalProof40 in
theorem conditionalWitness40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) ∧ (T2Space (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) ∧ (¬(Finite (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(Countable (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(Cardinal.mk (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(SequentialSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(SeqCompactSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (CompletelyNormalSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1), @OrderTopology (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) ∧ (¬(PreconnectedSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space branchAxiom1))) :=
  ⟨(fact0 branchAxiom1), (fact1 branchAxiom1), (fact4 branchAxiom1), (fact7 branchAxiom1), (fact8 branchAxiom1), (fact2 branchAxiom1), (fact10 branchAxiom1), (fact6 branchAxiom1), (fact5 branchAxiom1), (fact9 branchAxiom1), (fact16 branchAxiom1), (fact17 branchAxiom1), (fact18 branchAxiom1), (fact20 branchAxiom1), (fact19 branchAxiom1), (fact12 branchAxiom1), (fact22 branchAxiom1), (fact24 branchAxiom1), (fact25 branchAxiom1), (fact21 branchAxiom1), (fact26 branchAxiom1), (fact28 branchAxiom1), (fact14 branchAxiom1), (fact32 branchAxiom1), (fact33 branchAxiom1), (fact34 branchAxiom1), (fact35 branchAxiom1), (fact37 branchAxiom1), (fact36 branchAxiom1), (fact38 branchAxiom1)⟩

namespace conditionalProof43
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := TopologyByExample.FedorchukDuplicate.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := TopologyByExample.FedorchukDuplicate.t2Space
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) := TopologyByExample.FedorchukDuplicate.not_weightAtMostContinuum
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic10 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic10 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FedorchukDuplicate.not_ccc
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic8 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic10 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.FedorchukDuplicate.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic55 _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact8 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic8 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) :=
  propLogic3 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) := TopologyByExample.FedorchukDuplicate.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) :=
  propLogic23 _ _ _ (fact11 branchAxiom1) (fact12 branchAxiom1) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic10 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic71 _ _ _ (fact13 branchAxiom1) (fact14 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic76 _ _ _ (fact4 branchAxiom1) (fact12 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic38 _ _ _ (fact16 branchAxiom1) (fact17 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := TopologyByExample.FedorchukDuplicate.countablyTightSpace
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic93 _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact17 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := TopologyByExample.FedorchukDuplicate.completelyNormalSpace
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic25 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic30 _ _ _ (fact16 branchAxiom1) (fact9 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic61 _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact15 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic10 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic86 _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact17 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := TopologyByExample.FedorchukDuplicate.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic50 _ _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact4 branchAxiom1) (fact22 branchAxiom1) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) (h4 := h4))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic10 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.FedorchukDuplicate.Space branchAxiom1), @OrderTopology (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) _ o.toPreorder) := by
  have h44 : (∃ o : LinearOrder (TopologyByExample.FedorchukDuplicate.Space branchAxiom1), @OrderTopology (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) → (FirstCountableTopology (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.FedorchukDuplicate.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))
  have h43 : ¬(∃ o : LinearOrder (TopologyByExample.FedorchukDuplicate.Space branchAxiom1), @OrderTopology (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) _ o.toPreorder) := propLogic57 (TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.FedorchukDuplicate.Space branchAxiom1), @OrderTopology (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) _ o.toPreorder) (fact19 branchAxiom1) (fact9 branchAxiom1) h44
  exact h43
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic8 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic10 _ _ (fact15 branchAxiom1) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic8 _ _ (fact32 branchAxiom1) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) := TopologyByExample.FedorchukDuplicate.not_preconnectedSpace
end conditionalProof43
open conditionalProof43 in
theorem conditionalWitness43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) ∧ (T2Space (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) ∧ (¬(Finite (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(Countable (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(Cardinal.mk (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(∀ S : Set (Set (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(SequentialSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(SeqCompactSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (CompletelyNormalSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (ZeroDimensionalSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) ∧ (¬(ExtremallyDisconnected (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.FedorchukDuplicate.Space branchAxiom1), @OrderTopology (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(PreconnectedSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  ⟨(fact0 branchAxiom1), (fact1 branchAxiom1), (fact4 branchAxiom1), (fact7 branchAxiom1), (fact8 branchAxiom1), (fact2 branchAxiom1), (fact10 branchAxiom1), (fact6 branchAxiom1), (fact5 branchAxiom1), (fact9 branchAxiom1), (fact15 branchAxiom1), (fact18 branchAxiom1), (fact19 branchAxiom1), (fact20 branchAxiom1), (fact17 branchAxiom1), (fact12 branchAxiom1), (fact22 branchAxiom1), (fact23 branchAxiom1), (fact24 branchAxiom1), (fact21 branchAxiom1), (fact25 branchAxiom1), (fact26 branchAxiom1), (fact27 branchAxiom1), (fact29 branchAxiom1), (fact28 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1), (fact33 branchAxiom1), (fact32 branchAxiom1), (fact34 branchAxiom1)⟩

namespace conditionalProof45
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.compactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.t2Space_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := TopologyByExample.Ostaszewski.not_sequentialSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic8 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic3 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.completelyNormalSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic30 _ _ _ (fact10 branchAxiom1) (fact4 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic124 _ _ _ _ (fact7 branchAxiom1) (fact9 branchAxiom1) (fact11 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ≤ Cardinal.continuum := TopologyByExample.Ostaszewski.cardinalityAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.weightAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic8 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.hereditarilySeparableSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 _ _ (fact16 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact17 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic3 _ _ (fact16 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic57 _ _ _ (fact19 branchAxiom1) (fact3 branchAxiom1) (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.seqCompactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic23 _ _ _ (fact21 branchAxiom1) (fact6 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic25 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic61 _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact3 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.scatteredSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic65 _ _ _ _ (fact26 branchAxiom1) (fact1 branchAxiom1) (fact25 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic50 _ _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact6 branchAxiom1) (fact23 branchAxiom1) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (h4 := h4))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) := by
  have h44 : (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) → (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))
  have h43 : ¬(∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) := propLogic57 (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) (fact18 branchAxiom1) (fact4 branchAxiom1) h44
  exact h43
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic38 _ _ _ (fact8 branchAxiom1) (fact15 branchAxiom1) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic8 _ _ (fact32 branchAxiom1) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic60 _ _ _ (fact25 branchAxiom1) (fact7 branchAxiom1) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 _ _ (fact15 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic32 _ _ _ (fact34 branchAxiom1) (fact35 branchAxiom1) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
end conditionalProof45
open conditionalProof45 in
theorem conditionalWitness45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (¬(Finite (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(Countable (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (Cardinal.mk (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (¬(ExtremallyDisconnected (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(PreconnectedSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  ⟨(fact0 branchAxiom1), (fact1 branchAxiom1), (fact6 branchAxiom1), (fact12 branchAxiom1), (fact13 branchAxiom1), (fact14 branchAxiom1), (fact15 branchAxiom1), (fact17 branchAxiom1), (fact18 branchAxiom1), (fact4 branchAxiom1), (fact3 branchAxiom1), (fact2 branchAxiom1), (fact19 branchAxiom1), (fact20 branchAxiom1), (fact21 branchAxiom1), (fact22 branchAxiom1), (fact23 branchAxiom1), (fact11 branchAxiom1), (fact24 branchAxiom1), (fact8 branchAxiom1), (fact16 branchAxiom1), (fact25 branchAxiom1), (fact27 branchAxiom1), (fact29 branchAxiom1), (fact28 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1), (fact33 branchAxiom1), (fact32 branchAxiom1), (fact36 branchAxiom1)⟩

theorem conditional67_contextAxiom0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.continuum.{0} = Cardinal.aleph 1 := by
  classical
  have h2 : (TopologyByExample.OrdinalCombinatorics.Diamond) → (Cardinal.continuum.{0} = Cardinal.aleph 1) := TopologyByExample.OrdinalCombinatorics.Diamond.continuum_hypothesis
  have h1 : Cardinal.continuum.{0} = Cardinal.aleph 1 := by tauto
  exact h1
assert_standard_axioms conditional67_contextAxiom0
namespace conditionalProof67
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)) := TopologyByExample.CHCompactSSpace.compactSpace
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic0 _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.t2Space
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)) := TopologyByExample.CHCompactSSpace.t2Space
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic0 _ _ _ (fact3 branchAxiom1) (fact4 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) := TopologyByExample.CHCompactSSpace.not_scatteredSpace
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic86 _ _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fact6 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic8 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact8 branchAxiom1) («conditional_rule.sum-finite» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.Fedorchuk.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic55 _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact10 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic10 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk.Space branchAxiom1)) := TopologyByExample.Fedorchuk.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic76 _ _ _ (fact13 branchAxiom1) (fact14 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) :=
  propLogic12 _ _ _ (fact15 branchAxiom1) («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) :=
  propLogic92 _ _ _ (fact2 branchAxiom1) (fact16 branchAxiom1) (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) ≤ Cardinal.continuum) :=
  propLogic12 _ _ _ (fact10 branchAxiom1) («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)) := TopologyByExample.CHCompactSSpace.firstCountableTopology
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)) ≤ Cardinal.continuum :=
  propLogic15 _ _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fact20 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)) :=
  propLogic19 _ _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fact21 branchAxiom1) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) (h3 := h3))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic0 _ _ _ (fact19 branchAxiom1) (fact22 branchAxiom1) («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) := TopologyByExample.CHCompactSSpace.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic8 _ _ (fact24 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact25 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact26 branchAxiom1) («conditional_rule.sum-metrizable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)) := TopologyByExample.CHCompactSSpace.hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)) :=
  propLogic4 _ _ (fact30 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic0 _ _ _ (fact29 branchAxiom1) (fact31 branchAxiom1) («conditional_rule.sum-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Fedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact29 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact31 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ _ (fact33 branchAxiom1) (fact34 branchAxiom1) («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) :=
  propLogic12 _ _ _ (fact11 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic73 _ _ _ _ (fact3 branchAxiom1) (fact19 branchAxiom1) (fact10 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic10 _ _ (fact37 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) :=
  propLogic12 _ _ _ (fact38 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) :=
  propLogic12 _ _ _ (fact37 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic3 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)) :=
  propLogic3 _ _ (fact30 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic0 _ _ _ (fact41 branchAxiom1) (fact42 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic75 _ _ _ _ (fact3 branchAxiom1) (fact29 branchAxiom1) (fact10 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) :=
  propLogic12 _ _ _ (fact44 branchAxiom1) («conditional_rule.sum-radial» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)) :=
  propLogic3 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)) :=
  propLogic4 _ _ (fact20 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic21 _ _ _ (fact47 branchAxiom1) (fact48 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)) :=
  propLogic45 _ _ _ (fact46 branchAxiom1) (fact49 branchAxiom1) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) (h2 := h2))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic84 _ _ _ (fact50 branchAxiom1) («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.completelyNormalSpace
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic25 _ _ (fact52 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic25 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) :=
  propLogic26 _ _ _ (fact53 branchAxiom1) (fact54 branchAxiom1) («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact25 branchAxiom1) («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic37 _ _ _ (fact4 branchAxiom1) (fact24 branchAxiom1) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact57 branchAxiom1) («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact24 branchAxiom1) («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic0 _ _ _ (fact28 branchAxiom1) (fact30 branchAxiom1) («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact6 branchAxiom1) («conditional_rule.sum-scattered» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)) := TopologyByExample.CHCompactSSpace.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic0 _ _ _ (fact62 branchAxiom1) (fact63 branchAxiom1) («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic32 _ _ _ (fact4 branchAxiom1) (fact49 branchAxiom1) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact65 branchAxiom1) («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic50 _ _ _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fact8 branchAxiom1) (fact54 branchAxiom1) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) (h4 := h4))
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact67 branchAxiom1) («conditional_rule.sum-f-space» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)) _ o.toPreorder) := by
  have h111 : (∃ o : LinearOrder (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)) _ o.toPreorder) → (CompletelyNormalSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))
  have h110 : ¬(∃ o : LinearOrder (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) (∃ o : LinearOrder (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)) _ o.toPreorder) (fact24 branchAxiom1) h111
  exact h110
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))), @OrderTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) _ o.toPreorder) :=
  propLogic42 _ _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact69 branchAxiom1) («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic31 _ _ _ (fact20 branchAxiom1) (fact26 branchAxiom1) (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact71 branchAxiom1) («conditional_rule.sum-dyadic» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic38 _ _ _ (fact34 branchAxiom1) (fact26 branchAxiom1) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) (h2 := h2))
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact73 branchAxiom1) («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) :=
  propLogic32 _ _ _ (fact31 branchAxiom1) (fact26 branchAxiom1) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact75 branchAxiom1) («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) :=
  have _h126 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h127 : Nonempty (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)) := TopologyByExample.CHCompactSSpace.nonempty
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))
end conditionalProof67
open conditionalProof67 in
theorem conditionalWitness67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) ∧ (T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) ∧ (¬(Finite ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))) ∧ (¬(Countable ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))) ∧ (¬(Cardinal.mk ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) ∧ (∀ S : Set (Set ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))) ∧ (¬(SequentialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))) ∧ (¬(SeqCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))) ∧ (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))), @OrderTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CHCompactSSpace.Space (conditional67_contextAxiom0 branchAxiom1))))) :=
  ⟨(fact2 branchAxiom1), (fact5 branchAxiom1), (fact9 branchAxiom1), (fact17 branchAxiom1), (fact18 branchAxiom1), (fact23 branchAxiom1), (fact27 branchAxiom1), (fact32 branchAxiom1), (fact35 branchAxiom1), (fact36 branchAxiom1), (fact39 branchAxiom1), (fact40 branchAxiom1), (fact43 branchAxiom1), (fact45 branchAxiom1), (fact16 branchAxiom1), (fact51 branchAxiom1), (fact55 branchAxiom1), (fact56 branchAxiom1), (fact58 branchAxiom1), (fact59 branchAxiom1), (fact60 branchAxiom1), (fact61 branchAxiom1), (fact64 branchAxiom1), (fact66 branchAxiom1), (fact68 branchAxiom1), (fact70 branchAxiom1), (fact72 branchAxiom1), (fact74 branchAxiom1), (fact76 branchAxiom1), (fact77 branchAxiom1)⟩

namespace conditionalProof69
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.compactSpace
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)) :=
  propLogic0 _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.t2Space
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.t2Space
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)) :=
  propLogic0 _ _ _ (fact3 branchAxiom1) (fact4 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic95 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic29 _ _ _ (fact7 branchAxiom1) («conditional_rule.sum-finite» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.preconnectedSpace
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder := TopologyByExample.ClosedLongRayCPlus.linearlyOrderable
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_weightAtMostContinuum
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic10 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
  have h14 : (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) → (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := h3) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
  have h11 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := propLogic34 (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) (fact9 branchAxiom1) (fact10 branchAxiom1) (fact12 branchAxiom1) h14
  exact h11
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic29 _ _ _ (fact13 branchAxiom1) («conditional_rule.sum-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic10 _ _ (fact14 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk TopologyByExample.ClosedLongRayCPlus.Space ≤ Cardinal.continuum) :=
  propLogic53 _ _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fact11 branchAxiom1) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (h3 := h3))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)) ≤ Cardinal.continuum) :=
  propLogic29 _ _ _ (fact16 branchAxiom1) («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic29 _ _ _ (fact11 branchAxiom1) («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic55 _ _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fact16 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic8 _ _ (fact19 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic29 _ _ _ (fact20 branchAxiom1) («conditional_rule.sum-metrizable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h32 : (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space)
    have h31 : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space := propLogic4 (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space) (fact10 branchAxiom1) h32
    exact h31
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set TopologyByExample.ClosedLongRayCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic101 _ _ _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fact22 branchAxiom1) (fact16 branchAxiom1) (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (h4 := h4))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic29 _ _ _ (fact23 branchAxiom1) («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic29 _ _ _ (fact19 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_countablyTightSpace
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic8 _ _ (fact26 branchAxiom1) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic10 _ _ (fact27 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic29 _ _ _ (fact28 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic29 _ _ _ (fact27 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic29 _ _ _ (fact26 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 _ _ (fact32 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.Fedorchuk.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic75 _ _ _ _ (fact3 branchAxiom1) (fact33 branchAxiom1) (fact34 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic12 _ _ _ (fact35 branchAxiom1) («conditional_rule.sum-radial» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic55 _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact34 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 _ _ (fact37 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic10 _ _ (fact38 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk.Space branchAxiom1)) := TopologyByExample.Fedorchuk.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic76 _ _ _ (fact39 branchAxiom1) (fact40 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic12 _ _ _ (fact41 branchAxiom1) («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)) :=
  propLogic84 _ _ _ (fact6 branchAxiom1) («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.completelyNormalSpace
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic25 _ _ (fact44 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h70 : (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space)
    have h69 : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space := propLogic3 (CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (fact10 branchAxiom1) h70
    exact h69
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic25 _ _ (fact46 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic26 _ _ _ (fact45 branchAxiom1) (fact47 branchAxiom1) («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic4 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic30 _ _ _ (fact49 branchAxiom1) (fact19 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic29 _ _ _ (fact50 branchAxiom1) («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic61 _ _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fact28 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic29 _ _ _ (fact52 branchAxiom1) («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)) :=
  propLogic0 _ _ _ (fact44 branchAxiom1) (fact46 branchAxiom1) («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic8 _ _ (fact26 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic29 _ _ _ (fact55 branchAxiom1) («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic3 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic38 _ _ _ (fact1 branchAxiom1) (fact7 branchAxiom1) (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic30 _ _ _ (fact9 branchAxiom1) (fact58 branchAxiom1) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic31 _ _ _ (fact57 branchAxiom1) (fact59 branchAxiom1) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic29 _ _ _ (fact60 branchAxiom1) («conditional_rule.sum-scattered» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic10 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic30 _ _ _ (fact9 branchAxiom1) (fact62 branchAxiom1) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic29 _ _ _ (fact63 branchAxiom1) («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic25 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic32 _ _ _ (fact4 branchAxiom1) (fact65 branchAxiom1) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic29 _ _ _ (fact66 branchAxiom1) («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.RealcompactSpace TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic14 _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic3 _ _ (fact68 branchAxiom1) (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic66 _ _ _ _ (fact69 branchAxiom1) (fact4 branchAxiom1) (fact6 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic29 _ _ _ (fact70 branchAxiom1) («conditional_rule.sum-f-space» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic3 _ _ (fact32 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.Fedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.Fedorchuk.Space branchAxiom1) _ o.toPreorder) := by
  have h123 : (∃ o : LinearOrder (TopologyByExample.Fedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.Fedorchuk.Space branchAxiom1) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) → (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fedorchuk.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1))
  have h120 : ¬(∃ o : LinearOrder (TopologyByExample.Fedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.Fedorchuk.Space branchAxiom1) _ o.toPreorder) := propLogic57 (TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.Fedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.Fedorchuk.Space branchAxiom1) _ o.toPreorder) (fact72 branchAxiom1) (fact37 branchAxiom1) h123
  exact h120
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)), @OrderTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)) _ o.toPreorder) :=
  propLogic43 _ _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact73 branchAxiom1) («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic8 _ _ (fact23 branchAxiom1) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic29 _ _ _ (fact75 branchAxiom1) («conditional_rule.sum-dyadic» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic10 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic8 _ _ (fact77 branchAxiom1) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic29 _ _ _ (fact78 branchAxiom1) («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic29 _ _ _ (fact77 branchAxiom1) («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  have _h138 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h139 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.nonempty
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ClosedLongRayCPlus.Space)))
end conditionalProof69
open conditionalProof69 in
theorem conditionalWitness69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) ∧ (T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) ∧ (¬(Finite ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(Countable ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)), @OrderTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ClosedLongRayCPlus.Space)))) :=
  ⟨(fact2 branchAxiom1), (fact5 branchAxiom1), (fact8 branchAxiom1), (fact15 branchAxiom1), (fact17 branchAxiom1), (fact18 branchAxiom1), (fact21 branchAxiom1), (fact14 branchAxiom1), (fact24 branchAxiom1), (fact25 branchAxiom1), (fact29 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1), (fact36 branchAxiom1), (fact42 branchAxiom1), (fact43 branchAxiom1), (fact48 branchAxiom1), (fact51 branchAxiom1), (fact53 branchAxiom1), (fact54 branchAxiom1), (fact56 branchAxiom1), (fact61 branchAxiom1), (fact64 branchAxiom1), (fact67 branchAxiom1), (fact71 branchAxiom1), (fact74 branchAxiom1), (fact76 branchAxiom1), (fact79 branchAxiom1), (fact80 branchAxiom1), (fact81 branchAxiom1)⟩

namespace conditionalProof76
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic2 _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.t2Space
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic2 _ _ _ (fact3 branchAxiom1) (fact4 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.Fedorchuk.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic55 _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact6 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic10 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic13 _ _ _ (fact9 branchAxiom1) («conditional_rule.sum-finite» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk.Space branchAxiom1)) := TopologyByExample.Fedorchuk.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic76 _ _ _ (fact9 branchAxiom1) (fact11 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic13 _ _ _ (fact12 branchAxiom1) («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic92 _ _ _ (fact2 branchAxiom1) (fact13 branchAxiom1) (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) :=
  propLogic13 _ _ _ (fact6 branchAxiom1) («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space :=
  propLogic19 _ _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fact17 branchAxiom1) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (h3 := h3))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic2 _ _ _ (fact16 branchAxiom1) (fact18 branchAxiom1) («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic13 _ _ _ (fact20 branchAxiom1) («conditional_rule.sum-metrizable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 _ _ (fact22 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.separableSpace
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic2 _ _ _ (fact23 branchAxiom1) (fact24 branchAxiom1) («conditional_rule.sum-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Fedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact23 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact24 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ _ (fact26 branchAxiom1) (fact27 branchAxiom1) («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic13 _ _ _ (fact7 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic73 _ _ _ _ (fact3 branchAxiom1) (fact16 branchAxiom1) (fact6 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic10 _ _ (fact30 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic13 _ _ _ (fact31 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic13 _ _ _ (fact30 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic3 _ _ (fact22 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic3 _ _ (fact35 branchAxiom1) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic2 _ _ _ (fact34 branchAxiom1) (fact36 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic75 _ _ _ _ (fact3 branchAxiom1) (fact23 branchAxiom1) (fact6 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic13 _ _ _ (fact38 branchAxiom1) («conditional_rule.sum-radial» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic6 _ _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fact40 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic37 _ _ _ (fact4 branchAxiom1) (fact42 branchAxiom1) (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space :=
  propLogic23 _ _ _ (fact41 branchAxiom1) (fact43 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic24 _ _ _ (fact44 branchAxiom1) («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.completelyNormalSpace
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic25 _ _ (fact46 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) :=
  propLogic25 _ _ (fact17 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic28 _ _ _ (fact47 branchAxiom1) (fact48 branchAxiom1) («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic30 _ _ _ (fact50 branchAxiom1) (fact7 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic13 _ _ _ (fact51 branchAxiom1) («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 _ _ (fact46 branchAxiom1) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic3 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic79 _ _ _ _ _ (fact26 branchAxiom1) (fact53 branchAxiom1) (fact54 branchAxiom1) (fact51 branchAxiom1) (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic13 _ _ _ (fact55 branchAxiom1) («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic11 _ _ _ (fact57 branchAxiom1) («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic11 _ _ _ (fact59 branchAxiom1) («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic37 _ _ _ (fact16 branchAxiom1) (fact6 branchAxiom1) (fun _ _ ↦ «conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic13 _ _ _ (fact61 branchAxiom1) («conditional_rule.sum-scattered» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic4 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space :=
  propLogic65 _ _ _ _ (fact64 branchAxiom1) (fact4 branchAxiom1) (fact40 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic2 _ _ _ (fact63 branchAxiom1) (fact65 branchAxiom1) («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic50 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact9 branchAxiom1) (fact47 branchAxiom1) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h4 := h4))
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic10 _ _ (fact67 branchAxiom1) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic13 _ _ _ (fact68 branchAxiom1) («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic13 _ _ _ (fact67 branchAxiom1) («conditional_rule.sum-f-space» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.Fedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.Fedorchuk.Space branchAxiom1) _ o.toPreorder) := by
  have h111 : (∃ o : LinearOrder (TopologyByExample.Fedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.Fedorchuk.Space branchAxiom1) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) → (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fedorchuk.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1))
  have h110 : ¬(∃ o : LinearOrder (TopologyByExample.Fedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.Fedorchuk.Space branchAxiom1) _ o.toPreorder) := propLogic57 (TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.Fedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.Fedorchuk.Space branchAxiom1) _ o.toPreorder) (fact34 branchAxiom1) (fact7 branchAxiom1) h111
  exact h110
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder) :=
  propLogic80 _ _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact71 branchAxiom1) («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic38 _ _ _ (fact46 branchAxiom1) (fact20 branchAxiom1) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic13 _ _ _ (fact73 branchAxiom1) («conditional_rule.sum-dyadic» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic37 _ _ _ (fact16 branchAxiom1) (fact6 branchAxiom1) (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 _ _ (fact75 branchAxiom1) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic13 _ _ _ (fact76 branchAxiom1) («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic13 _ _ _ (fact75 branchAxiom1) («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  have _h126 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h127 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
end conditionalProof76
open conditionalProof76 in
theorem conditionalWitness76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(Finite ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) :=
  ⟨(fact2 branchAxiom1), (fact5 branchAxiom1), (fact10 branchAxiom1), (fact14 branchAxiom1), (fact15 branchAxiom1), (fact19 branchAxiom1), (fact21 branchAxiom1), (fact25 branchAxiom1), (fact28 branchAxiom1), (fact29 branchAxiom1), (fact32 branchAxiom1), (fact33 branchAxiom1), (fact37 branchAxiom1), (fact39 branchAxiom1), (fact13 branchAxiom1), (fact45 branchAxiom1), (fact49 branchAxiom1), (fact52 branchAxiom1), (fact56 branchAxiom1), (fact58 branchAxiom1), (fact60 branchAxiom1), (fact62 branchAxiom1), (fact66 branchAxiom1), (fact69 branchAxiom1), (fact70 branchAxiom1), (fact72 branchAxiom1), (fact74 branchAxiom1), (fact77 branchAxiom1), (fact78 branchAxiom1), (fact79 branchAxiom1)⟩

namespace conditionalProof77
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic2 _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.t2Space
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic2 _ _ _ (fact3 branchAxiom1) (fact4 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.Fedorchuk.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic55 _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact6 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic10 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ (fact9 branchAxiom1) («conditional_rule.sum-finite» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic3 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.Helly.Space :=
  propLogic3 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic2 _ _ _ (fact11 branchAxiom1) (fact12 branchAxiom1) («conditional_rule.sum-t1» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ (fact14 branchAxiom1) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact16 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic10 _ _ (fact18 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic44 _ _ _ (fact17 branchAxiom1) (fact19 branchAxiom1) (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Helly.Space) :=
  propLogic21 _ _ _ (fact15 branchAxiom1) (fact20 branchAxiom1) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic11 _ _ _ (fact21 branchAxiom1) («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic31 _ _ _ (fact13 branchAxiom1) (fact22 branchAxiom1) (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) :=
  propLogic13 _ _ _ (fact6 branchAxiom1) («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic3 _ _ (fact26 branchAxiom1) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogic19 _ _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fact27 branchAxiom1) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h3 := h3))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic2 _ _ _ (fact25 branchAxiom1) (fact28 branchAxiom1) («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ (fact30 branchAxiom1) («conditional_rule.sum-metrizable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 _ _ (fact32 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic2 _ _ _ (fact33 branchAxiom1) (fact16 branchAxiom1) («conditional_rule.sum-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Fedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact33 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ _ (fact35 branchAxiom1) (fact17 branchAxiom1) («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ (fact7 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic73 _ _ _ _ (fact3 branchAxiom1) (fact25 branchAxiom1) (fact6 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic10 _ _ (fact38 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ (fact39 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ (fact38 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic3 _ _ (fact32 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ (fact43 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ (fact44 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ (fact45 branchAxiom1) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic2 _ _ _ (fact42 branchAxiom1) (fact46 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic75 _ _ _ _ (fact3 branchAxiom1) (fact33 branchAxiom1) (fact6 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ (fact48 branchAxiom1) («conditional_rule.sum-radial» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk.Space branchAxiom1)) := TopologyByExample.Fedorchuk.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic76 _ _ _ (fact9 branchAxiom1) (fact50 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ (fact51 branchAxiom1) («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) :=
  propLogic44 _ _ _ (fact45 branchAxiom1) (fact20 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space :=
  propLogic45 _ _ _ (fact12 branchAxiom1) (fact53 branchAxiom1) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.Helly.Space)) (h2 := h2))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic24 _ _ _ (fact54 branchAxiom1) («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.completelyNormalSpace
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic25 _ _ (fact56 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogic25 _ _ (fact27 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic28 _ _ _ (fact57 branchAxiom1) (fact58 branchAxiom1) («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic30 _ _ _ (fact60 branchAxiom1) (fact7 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ (fact61 branchAxiom1) («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 _ _ (fact56 branchAxiom1) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic79 _ _ _ _ _ (fact35 branchAxiom1) (fact63 branchAxiom1) (fact11 branchAxiom1) (fact61 branchAxiom1) (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ (fact64 branchAxiom1) («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic11 _ _ _ (fact66 branchAxiom1) («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic11 _ _ _ (fact18 branchAxiom1) («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic37 _ _ _ (fact25 branchAxiom1) (fact6 branchAxiom1) (fun _ _ ↦ «conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ (fact69 branchAxiom1) («conditional_rule.sum-scattered» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ (fact15 branchAxiom1) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic8 _ _ (fact66 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic30 _ _ _ (fact71 branchAxiom1) (fact72 branchAxiom1) (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic11 _ _ _ (fact73 branchAxiom1) («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic50 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact9 branchAxiom1) (fact57 branchAxiom1) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h4 := h4))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic10 _ _ (fact75 branchAxiom1) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ (fact76 branchAxiom1) («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ (fact75 branchAxiom1) («conditional_rule.sum-f-space» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.Fedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.Fedorchuk.Space branchAxiom1) _ o.toPreorder) := by
  have h131 : (∃ o : LinearOrder (TopologyByExample.Fedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.Fedorchuk.Space branchAxiom1) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) → (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fedorchuk.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1))
  have h130 : ¬(∃ o : LinearOrder (TopologyByExample.Fedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.Fedorchuk.Space branchAxiom1) _ o.toPreorder) := propLogic57 (TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.Fedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.Fedorchuk.Space branchAxiom1) _ o.toPreorder) (fact42 branchAxiom1) (fact7 branchAxiom1) h131
  exact h130
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder) :=
  propLogic80 _ _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact79 branchAxiom1) («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic38 _ _ _ (fact56 branchAxiom1) (fact30 branchAxiom1) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ (fact81 branchAxiom1) («conditional_rule.sum-dyadic» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic37 _ _ _ (fact25 branchAxiom1) (fact6 branchAxiom1) (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 _ _ (fact83 branchAxiom1) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ (fact84 branchAxiom1) («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ (fact83 branchAxiom1) («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  have _h146 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h147 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
end conditionalProof77
open conditionalProof77 in
theorem conditionalWitness77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(Finite ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) :=
  ⟨(fact2 branchAxiom1), (fact5 branchAxiom1), (fact10 branchAxiom1), (fact23 branchAxiom1), (fact24 branchAxiom1), (fact29 branchAxiom1), (fact31 branchAxiom1), (fact34 branchAxiom1), (fact36 branchAxiom1), (fact37 branchAxiom1), (fact40 branchAxiom1), (fact41 branchAxiom1), (fact47 branchAxiom1), (fact49 branchAxiom1), (fact52 branchAxiom1), (fact55 branchAxiom1), (fact59 branchAxiom1), (fact62 branchAxiom1), (fact65 branchAxiom1), (fact67 branchAxiom1), (fact68 branchAxiom1), (fact70 branchAxiom1), (fact74 branchAxiom1), (fact77 branchAxiom1), (fact78 branchAxiom1), (fact80 branchAxiom1), (fact82 branchAxiom1), (fact85 branchAxiom1), (fact86 branchAxiom1), (fact87 branchAxiom1)⟩

theorem conditional87_contextAxiom0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SuslinLine.ExistsBinarySouslinTree := by
  classical
  have h2 : (TopologyByExample.OrdinalCombinatorics.Diamond) → (TopologyByExample.SuslinLine.ExistsBinarySouslinTree) := TopologyByExample.SetTheory.existsBinarySouslinTree_of_diamond
  have h1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree := by tauto
  exact h1
assert_standard_axioms conditional87_contextAxiom0
namespace conditionalProof87
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.compactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic2 _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.t2Space_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic2 _ _ _ (fact3 branchAxiom1) (fact4 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) := by exact TopologyByExample.SuslinProductCone.interval_not_separable (conditional87_contextAxiom0 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ (fact8 branchAxiom1) («conditional_rule.sum-finite» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ (fact6 branchAxiom1) («conditional_rule.sum-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  propLogic10 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ≤ Cardinal.continuum := TopologyByExample.Ostaszewski.cardinalityAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) :=
  propLogic4 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) :=
  propLogic14 _ _ _ (fact13 branchAxiom1) (fact14 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) ≤ Cardinal.continuum :=
  propLogic15 _ _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fact15 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) ≤ Cardinal.continuum :=
  propLogic2 _ _ _ (fact12 branchAxiom1) (fact16 branchAxiom1) («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.weightAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) :=
  propLogic19 _ _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fact16 branchAxiom1) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) (h3 := h3))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic2 _ _ _ (fact18 branchAxiom1) (fact19 branchAxiom1) («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic30 _ _ _ (fact13 branchAxiom1) (fact7 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ (fact22 branchAxiom1) («conditional_rule.sum-metrizable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.hereditarilySeparableSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 _ _ (fact24 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact25 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) :=
  propLogic4 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LindelofSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) :=
  propLogic3 _ _ (fact27 branchAxiom1) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : HereditarilyLindelofSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) :=
  propLogic5 _ _ _ (fact28 branchAxiom1) (fact14 branchAxiom1) (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact29 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ _ (fact26 branchAxiom1) (fact30 branchAxiom1) («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := TopologyByExample.Ostaszewski.not_sequentialSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 _ _ (fact32 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 _ _ (fact33 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  propLogic13 _ _ _ (fact34 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  propLogic13 _ _ _ (fact33 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  propLogic13 _ _ _ (fact32 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic3 _ _ (fact24 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) :=
  propLogic4 _ _ (fact15 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) :=
  propLogic4 _ _ (fact39 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) :=
  propLogic3 _ _ (fact40 branchAxiom1) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic2 _ _ _ (fact38 branchAxiom1) (fact41 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic57 _ _ _ (fact38 branchAxiom1) (fact33 branchAxiom1) (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  propLogic13 _ _ _ (fact43 branchAxiom1) («conditional_rule.sum-radial» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.seqCompactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) _ o.toPreorder := by exact TopologyByExample.CompactHausdorff.compactSuslinInterval_linearlyOrderable (conditional87_contextAxiom0 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) := by
  first
  | infer_instance
  |
    have h73 : (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) _ o.toPreorder) → (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) → (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)
      intro h1 h2
      let : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))
    have h72 : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) := propLogic17 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) _ o.toPreorder) (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) (fact46 branchAxiom1) (fact13 branchAxiom1) h73
    exact h72
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic2 _ _ _ (fact45 branchAxiom1) (fact47 branchAxiom1) («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) :=
  propLogic23 _ _ _ (fact47 branchAxiom1) (fact8 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) (h2 := h2))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic24 _ _ _ (fact49 branchAxiom1) («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.completelyNormalSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic25 _ _ (fact51 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) :=
  propLogic3 _ _ (fact14 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic25 _ _ (fact53 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  propLogic28 _ _ _ (fact52 branchAxiom1) (fact54 branchAxiom1) («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic30 _ _ _ (fact56 branchAxiom1) (fact34 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  propLogic13 _ _ _ (fact57 branchAxiom1) («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic61 _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact33 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  propLogic13 _ _ _ (fact59 branchAxiom1) («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic2 _ _ _ (fact51 branchAxiom1) (fact53 branchAxiom1) («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ (fact62 branchAxiom1) («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic49 _ _ _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fact15 branchAxiom1) (fact64 branchAxiom1) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ (fact65 branchAxiom1) («conditional_rule.sum-scattered» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic30 _ _ _ (fact67 branchAxiom1) (fact68 branchAxiom1) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ (fact69 branchAxiom1) («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) :=
  propLogic4 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) :=
  propLogic5 _ _ _ (fact4 branchAxiom1) (fact71 branchAxiom1) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreirreducibleSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic32 _ _ _ (fact72 branchAxiom1) (fact68 branchAxiom1) (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic38 _ _ _ (fact67 branchAxiom1) (fact73 branchAxiom1) (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ (fact74 branchAxiom1) («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic50 _ _ _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fact8 branchAxiom1) (fact54 branchAxiom1) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) (h4 := h4))
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ (fact76 branchAxiom1) («conditional_rule.sum-f-space» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) := by
  have h131 : (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) → (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))
  have h130 : ¬(∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) := propLogic57 (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) (fact26 branchAxiom1) (fact34 branchAxiom1) h131
  exact h130
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) _ o.toPreorder) :=
  propLogic80 _ _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact78 branchAxiom1) («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic38 _ _ _ (fact53 branchAxiom1) (fact22 branchAxiom1) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ (fact80 branchAxiom1) («conditional_rule.sum-dyadic» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) := by
  have h140 : (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) → (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) → (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) _ o.toPreorder) → (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) := h1
    let : PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))
  have h139 : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) := propLogic72 (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) _ o.toPreorder) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) (fact67 branchAxiom1) (fact46 branchAxiom1) (fact6 branchAxiom1) h140
  exact h139
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) :=
  propLogic8 _ _ (fact82 branchAxiom1) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ (fact83 branchAxiom1) («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ (fact82 branchAxiom1) («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) :=
  have _h146 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  have _h147 : Nonempty (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)) := inferInstance
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))
end conditionalProof87
open conditionalProof87 in
theorem conditionalWitness87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) ∧ (T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) ∧ (¬(Finite ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) ∧ (¬(Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) ∧ (Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) ∧ (∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) ∧ (¬(SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) ∧ (SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) ∧ (CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional87_contextAxiom0 branchAxiom1))))) :=
  ⟨(fact2 branchAxiom1), (fact5 branchAxiom1), (fact9 branchAxiom1), (fact11 branchAxiom1), (fact17 branchAxiom1), (fact20 branchAxiom1), (fact23 branchAxiom1), (fact10 branchAxiom1), (fact31 branchAxiom1), (fact35 branchAxiom1), (fact36 branchAxiom1), (fact37 branchAxiom1), (fact42 branchAxiom1), (fact44 branchAxiom1), (fact48 branchAxiom1), (fact50 branchAxiom1), (fact55 branchAxiom1), (fact58 branchAxiom1), (fact60 branchAxiom1), (fact61 branchAxiom1), (fact63 branchAxiom1), (fact66 branchAxiom1), (fact70 branchAxiom1), (fact75 branchAxiom1), (fact77 branchAxiom1), (fact79 branchAxiom1), (fact81 branchAxiom1), (fact84 branchAxiom1), (fact85 branchAxiom1), (fact86 branchAxiom1)⟩

theorem conditional94_contextAxiom0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.continuum.{0} = Cardinal.aleph 1 := by
  classical
  have h2 : (TopologyByExample.OrdinalCombinatorics.Diamond) → (Cardinal.continuum.{0} = Cardinal.aleph 1) := TopologyByExample.OrdinalCombinatorics.Diamond.continuum_hypothesis
  have h1 : Cardinal.continuum.{0} = Cardinal.aleph 1 := by tauto
  exact h1
assert_standard_axioms conditional94_contextAxiom0
namespace conditionalProof94
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.compactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) := TopologyByExample.KunenChCorson.compactSpace
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic0 _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.t2Space_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) := TopologyByExample.KunenChCorson.t2Space
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic0 _ _ _ (fact3 branchAxiom1) (fact4 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) := TopologyByExample.KunenChCorson.not_separableSpace
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact8 branchAxiom1) («conditional_rule.sum-finite» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact6 branchAxiom1) («conditional_rule.sum-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) :=
  propLogic10 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ≤ Cardinal.continuum := TopologyByExample.Ostaszewski.cardinalityAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) :=
  propLogic4 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) := TopologyByExample.KunenChCorson.perfectlyNormalSpace
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) :=
  propLogic14 _ _ _ (fact13 branchAxiom1) (fact14 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) ≤ Cardinal.continuum :=
  propLogic15 _ _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fact15 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) ≤ Cardinal.continuum :=
  propLogic0 _ _ _ (fact12 branchAxiom1) (fact16 branchAxiom1) («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.weightAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) :=
  propLogic19 _ _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fact16 branchAxiom1) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) (h3 := h3))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic0 _ _ _ (fact18 branchAxiom1) (fact19 branchAxiom1) («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic30 _ _ _ (fact13 branchAxiom1) (fact7 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact22 branchAxiom1) («conditional_rule.sum-metrizable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.hereditarilySeparableSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 _ _ (fact24 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact25 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SigmaCompactSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) :=
  propLogic4 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LindelofSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) :=
  propLogic3 _ _ (fact27 branchAxiom1) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : HereditarilyLindelofSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) :=
  propLogic5 _ _ _ (fact28 branchAxiom1) (fact14 branchAxiom1) (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact29 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ _ (fact26 branchAxiom1) (fact30 branchAxiom1) («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := TopologyByExample.Ostaszewski.not_sequentialSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 _ _ (fact32 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 _ _ (fact33 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) :=
  propLogic12 _ _ _ (fact34 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) :=
  propLogic12 _ _ _ (fact33 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) :=
  propLogic12 _ _ _ (fact32 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic3 _ _ (fact24 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CorsonCompactSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) := TopologyByExample.KunenChCorson.corsonCompactSpace
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) :=
  propLogic4 _ _ (fact39 branchAxiom1) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) :=
  propLogic4 _ _ (fact40 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) :=
  propLogic3 _ _ (fact41 branchAxiom1) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic0 _ _ _ (fact38 branchAxiom1) (fact42 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic57 _ _ _ (fact38 branchAxiom1) (fact33 branchAxiom1) (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) :=
  propLogic12 _ _ _ (fact44 branchAxiom1) («conditional_rule.sum-radial» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.seqCompactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) :=
  propLogic17 _ _ _ (fact41 branchAxiom1) (fact13 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic0 _ _ _ (fact46 branchAxiom1) (fact47 branchAxiom1) («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) :=
  propLogic23 _ _ _ (fact47 branchAxiom1) (fact8 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) (h2 := h2))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic84 _ _ _ (fact49 branchAxiom1) («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.completelyNormalSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic25 _ _ (fact51 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) :=
  propLogic3 _ _ (fact14 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic25 _ _ (fact53 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) :=
  propLogic26 _ _ _ (fact52 branchAxiom1) (fact54 branchAxiom1) («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic30 _ _ _ (fact56 branchAxiom1) (fact34 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) :=
  propLogic12 _ _ _ (fact57 branchAxiom1) («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic61 _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact33 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) :=
  propLogic12 _ _ _ (fact59 branchAxiom1) («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic0 _ _ _ (fact51 branchAxiom1) (fact53 branchAxiom1) («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact62 branchAxiom1) («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic49 _ _ _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fact15 branchAxiom1) (fact64 branchAxiom1) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact65 branchAxiom1) («conditional_rule.sum-scattered» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.scatteredSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic65 _ _ _ _ (fact67 branchAxiom1) (fact3 branchAxiom1) (fact68 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) := TopologyByExample.KunenChCorson.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic0 _ _ _ (fact69 branchAxiom1) (fact70 branchAxiom1) («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic50 _ _ _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) (fact8 branchAxiom1) (fact54 branchAxiom1) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) (h4 := h4))
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact72 branchAxiom1) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact73 branchAxiom1) («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact72 branchAxiom1) («conditional_rule.sum-f-space» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) _ o.toPreorder) := by
  have h125 : (TopologyByExample.CorsonCompactSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) → (∃ o : LinearOrder (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) _ o.toPreorder) → (TopologicalSpace.MetrizableSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))
  have h124 : ¬(∃ o : LinearOrder (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) _ o.toPreorder) := propLogic92 (TopologyByExample.CorsonCompactSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) (∃ o : LinearOrder (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) _ o.toPreorder) (TopologicalSpace.MetrizableSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) (fact39 branchAxiom1) (fact22 branchAxiom1) h125
  exact h124
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) _ o.toPreorder) :=
  propLogic42 _ _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact76 branchAxiom1) («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic38 _ _ _ (fact53 branchAxiom1) (fact22 branchAxiom1) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact78 branchAxiom1) («conditional_rule.sum-dyadic» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) :=
  propLogic38 _ _ _ (fact30 branchAxiom1) (fact22 branchAxiom1) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) (h2 := h2))
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) :=
  propLogic29 _ _ _ (fact80 branchAxiom1) («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 _ _ (fact33 branchAxiom1) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) :=
  propLogic12 _ _ _ (fact82 branchAxiom1) («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) :=
  have _h140 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  have _h141 : Nonempty (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)) := TopologyByExample.KunenChCorson.nonempty
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))
end conditionalProof94
open conditionalProof94 in
theorem conditionalWitness94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) ∧ (T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) ∧ (¬(Finite ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))) ∧ (¬(Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))) ∧ (Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))) ∧ (∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))) ∧ (¬(SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))) ∧ (SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))) ∧ (CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.KunenChCorson.Space (conditional94_contextAxiom0 branchAxiom1))))) :=
  ⟨(fact2 branchAxiom1), (fact5 branchAxiom1), (fact9 branchAxiom1), (fact11 branchAxiom1), (fact17 branchAxiom1), (fact20 branchAxiom1), (fact23 branchAxiom1), (fact10 branchAxiom1), (fact31 branchAxiom1), (fact35 branchAxiom1), (fact36 branchAxiom1), (fact37 branchAxiom1), (fact43 branchAxiom1), (fact45 branchAxiom1), (fact48 branchAxiom1), (fact50 branchAxiom1), (fact55 branchAxiom1), (fact58 branchAxiom1), (fact60 branchAxiom1), (fact61 branchAxiom1), (fact63 branchAxiom1), (fact66 branchAxiom1), (fact71 branchAxiom1), (fact74 branchAxiom1), (fact75 branchAxiom1), (fact77 branchAxiom1), (fact79 branchAxiom1), (fact81 branchAxiom1), (fact83 branchAxiom1), (fact84 branchAxiom1)⟩

namespace conditionalProof96
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.compactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic1 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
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
    have h7 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) (fact4 branchAxiom1) h8
    exact h7
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ _ (fact5 branchAxiom1) (fact6 branchAxiom1) («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic10 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic9 _ _ (fact11 branchAxiom1) («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic10 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic29 _ _ _ (fact13 branchAxiom1) («conditional_rule.sum-finite» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic36 _ _ (fact10 branchAxiom1) («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic29 _ _ _ (fact15 branchAxiom1) («conditional_rule.sum-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic10 _ _ (fact16 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ≤ Cardinal.continuum := TopologyByExample.Ostaszewski.cardinalityAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.OpenLongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.openLongRay
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.OpenLongRay ≤ Cardinal.continuum :=
  propLogic3 _ _ (fact19 branchAxiom1) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.OpenLongRay)) (h1 := h1))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum :=
  propLogic16 _ _ (fact20 branchAxiom1) («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum :=
  propLogic0 _ _ _ (fact18 branchAxiom1) (fact21 branchAxiom1) («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.weightAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic19 _ _ _ _ (fact1 branchAxiom1) (fact7 branchAxiom1) (fact21 branchAxiom1) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.OpenLongRay)) (h3 := h3))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 _ _ _ (fact23 branchAxiom1) (fact24 branchAxiom1) («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic9 _ _ (fact26 branchAxiom1) («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic10 _ _ (fact27 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic29 _ _ _ (fact28 branchAxiom1) («conditional_rule.sum-metrizable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic36 _ _ (fact9 branchAxiom1) («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic29 _ _ _ (fact30 branchAxiom1) («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic38 _ _ _ (fact33 branchAxiom1) (fact34 branchAxiom1) (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic22 _ _ _ (fact32 branchAxiom1) (fact35 branchAxiom1) («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic29 _ _ _ (fact36 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_sequentialSpace
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic10 _ _ (fact38 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic29 _ _ _ (fact39 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic29 _ _ _ (fact38 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic29 _ _ _ (fact42 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.hereditarilySeparableSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic3 _ _ (fact44 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := TopologyByExample.Ostaszewski.not_sequentialSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 _ _ (fact46 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic57 _ _ _ (fact45 branchAxiom1) (fact47 branchAxiom1) (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic12 _ _ _ (fact48 branchAxiom1) («conditional_rule.sum-radial» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.seqCompactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic68 _ _ (fact51 branchAxiom1) («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 _ _ _ (fact50 branchAxiom1) (fact52 branchAxiom1) («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ (fact51 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic10 _ _ (fact55 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) :=
  propLogic21 _ _ _ (fact54 branchAxiom1) (fact56 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay :=
  propLogic45 _ _ _ (fact32 branchAxiom1) (fact57 branchAxiom1) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OpenLongRay)) (h2 := h2))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ (fact58 branchAxiom1) (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic84 _ _ _ (fact59 branchAxiom1) («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.completelyNormalSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic25 _ _ (fact61 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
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
    have h92 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (fact4 branchAxiom1) h93
    exact h92
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic70 _ _ _ _ (fact63 branchAxiom1) (fact5 branchAxiom1) (fact6 branchAxiom1) («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic25 _ _ (fact64 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic26 _ _ _ (fact62 branchAxiom1) (fact65 branchAxiom1) («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic29 _ _ _ (fact27 branchAxiom1) («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic9 _ _ (fact34 branchAxiom1) («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic29 _ _ _ (fact68 branchAxiom1) («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 _ _ _ (fact61 branchAxiom1) (fact64 branchAxiom1) («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic8 _ _ (fact42 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic29 _ _ _ (fact71 branchAxiom1) («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic44 _ _ _ (fact73 branchAxiom1) (fact56 branchAxiom1) (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic36 _ _ (fact74 branchAxiom1) («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic29 _ _ _ (fact75 branchAxiom1) («conditional_rule.sum-scattered» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ (fact77 branchAxiom1) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic10 _ _ (fact26 branchAxiom1) (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic30 _ _ _ (fact78 branchAxiom1) (fact79 branchAxiom1) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic9 _ _ (fact80 branchAxiom1) («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic29 _ _ _ (fact81 branchAxiom1) («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreirreducibleSpace TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected TopologyByExample.OpenLongRay) :=
  propLogic38 _ _ _ (fact78 branchAxiom1) (fact83 branchAxiom1) (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic9 _ _ (fact84 branchAxiom1) («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic29 _ _ _ (fact85 branchAxiom1) («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic33 _ _ _ _ (fact5 branchAxiom1) (fact6 branchAxiom1) («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic66 _ _ _ _ (fact87 branchAxiom1) (fact7 branchAxiom1) (fact59 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic29 _ _ _ (fact88 branchAxiom1) («conditional_rule.sum-f-space» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ (fact90 branchAxiom1) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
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
  have h140 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder) := propLogic32 (∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder) (LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (fact91 branchAxiom1) (fact92 branchAxiom1) h143
  exact h140
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder) :=
  propLogic42 _ _ _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fact93 branchAxiom1) («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic8 _ _ (fact30 branchAxiom1) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic29 _ _ _ (fact95 branchAxiom1) («conditional_rule.sum-dyadic» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic10 _ _ (fact39 branchAxiom1) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic8 _ _ (fact97 branchAxiom1) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic29 _ _ _ (fact98 branchAxiom1) («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic29 _ _ _ (fact97 branchAxiom1) («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h158 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  have _h159 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
end conditionalProof96
open conditionalProof96 in
theorem conditionalWitness96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) :=
  ⟨(fact2 branchAxiom1), (fact8 branchAxiom1), (fact14 branchAxiom1), (fact17 branchAxiom1), (fact22 branchAxiom1), (fact25 branchAxiom1), (fact29 branchAxiom1), (fact16 branchAxiom1), (fact31 branchAxiom1), (fact37 branchAxiom1), (fact40 branchAxiom1), (fact41 branchAxiom1), (fact43 branchAxiom1), (fact49 branchAxiom1), (fact53 branchAxiom1), (fact60 branchAxiom1), (fact66 branchAxiom1), (fact67 branchAxiom1), (fact69 branchAxiom1), (fact70 branchAxiom1), (fact72 branchAxiom1), (fact76 branchAxiom1), (fact82 branchAxiom1), (fact86 branchAxiom1), (fact89 branchAxiom1), (fact94 branchAxiom1), (fact96 branchAxiom1), (fact99 branchAxiom1), (fact100 branchAxiom1), (fact101 branchAxiom1)⟩

namespace conditionalProof107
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
  propLogic3 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (ℕ → Bool) :=
  propLogic52 _ _ (fact2 branchAxiom1) («conditional_rule.countable-power-compact» (X := (Bool)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.compactSpace
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) :=
  propLogic2 _ _ _ (fact4 branchAxiom1) (fact5 branchAxiom1) («conditional_rule.sum-compact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.t2Space_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space Bool :=
  propLogic4 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (ℕ → Bool) :=
  propLogic52 _ _ (fact10 branchAxiom1) («conditional_rule.countable-power-t2» (X := (Bool)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ (fact7 branchAxiom1) (fact11 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool)))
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
    have h21 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := propLogic4 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (fact13 branchAxiom1) h22
    exact h21
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) :=
  propLogic2 _ _ _ (fact12 branchAxiom1) (fact14 branchAxiom1) («conditional_rule.sum-t2» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic10 _ _ (fact16 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic10 _ _ (fact17 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic11 _ _ _ (fact18 branchAxiom1) («conditional_rule.sum-finite» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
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
  have h34 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic86 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (fact5 branchAxiom1) (fact13 branchAxiom1) (fact20 branchAxiom1) h35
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
  have h33 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic87 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (fact13 branchAxiom1) (fact21 branchAxiom1) h36
  exact h33
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 _ _ (fact22 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic11 _ _ _ (fact23 branchAxiom1) («conditional_rule.sum-separable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic10 _ _ (fact24 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) :=
  propLogic53 _ _ _ _ (fact5 branchAxiom1) (fact14 branchAxiom1) (fact16 branchAxiom1) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h3 := h3))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum) :=
  propLogic11 _ _ _ (fact26 branchAxiom1) («conditional_rule.sum-cardinality-at-most-c» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic11 _ _ _ (fact16 branchAxiom1) («conditional_rule.sum-weight-at-most-c» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 _ _ (fact20 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic11 _ _ _ (fact29 branchAxiom1) («conditional_rule.sum-metrizable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic11 _ _ _ (fact22 branchAxiom1) («conditional_rule.sum-countable-chain-condition» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic11 _ _ _ (fact21 branchAxiom1) («conditional_rule.sum-first-countable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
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
  have h57 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic87 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (fact13 branchAxiom1) (fact21 branchAxiom1) h58
  exact h57
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 _ _ (fact33 branchAxiom1) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic10 _ _ (fact34 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic11 _ _ _ (fact35 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic11 _ _ _ (fact34 branchAxiom1) («conditional_rule.sum-sequential» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic11 _ _ _ (fact33 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.hereditarilySeparableSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic3 _ _ (fact39 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := TopologyByExample.Ostaszewski.not_sequentialSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 _ _ (fact41 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic57 _ _ _ (fact40 branchAxiom1) (fact42 branchAxiom1) (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic13 _ _ _ (fact43 branchAxiom1) («conditional_rule.sum-radial» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic13 _ _ _ (fact44 branchAxiom1) («conditional_rule.sum-radial» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.seqCompactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Countable Bool :=
  propLogic3 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace Bool :=
  propLogic60 _ _ _ (fact2 branchAxiom1) (fact47 branchAxiom1) (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ (fact48 branchAxiom1) («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ (fact46 branchAxiom1) (fact49 branchAxiom1) («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic6 _ _ _ _ (fact5 branchAxiom1) (fact14 branchAxiom1) (fact51 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) :=
  propLogic2 _ _ _ (fact50 branchAxiom1) (fact52 branchAxiom1) («conditional_rule.sum-sequentially-compact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic23 _ _ _ (fact52 branchAxiom1) (fact18 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h2 := h2))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) :=
  propLogic24 _ _ _ (fact54 branchAxiom1) («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.completelyNormalSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic25 _ _ (fact56 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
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
    have h97 : CompletelyNormalSpace (ℕ → Bool) := propLogic3 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (fact58 branchAxiom1) h98
    exact h97
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic25 _ _ (fact59 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic28 _ _ _ (fact57 branchAxiom1) (fact60 branchAxiom1) («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool)))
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
    have h102 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic3 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (fact13 branchAxiom1) h103
    exact h102
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic25 _ _ (fact62 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic28 _ _ _ (fact61 branchAxiom1) (fact63 branchAxiom1) («conditional_rule.sum-contains-beta-nat» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic4 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic30 _ _ _ (fact65 branchAxiom1) (fact21 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic11 _ _ _ (fact66 branchAxiom1) («conditional_rule.sum-perfectly-normal» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic11 _ _ _ (fact20 branchAxiom1) («conditional_rule.sum-hereditarily-paracompact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ (fact56 branchAxiom1) (fact59 branchAxiom1) («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) :=
  propLogic2 _ _ _ (fact69 branchAxiom1) (fact62 branchAxiom1) («conditional_rule.sum-completely-normal» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 _ _ (fact33 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic11 _ _ _ (fact71 branchAxiom1) («conditional_rule.sum-hereditarily-separable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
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
  propLogic64 _ _ (fact73 branchAxiom1) («conditional_rule.countable-power-scattered» (X := (Bool)))
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic11 _ _ _ (fact74 branchAxiom1) («conditional_rule.sum-scattered» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic13 _ _ _ (fact75 branchAxiom1) («conditional_rule.sum-scattered» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.scatteredSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic65 _ _ _ _ (fact77 branchAxiom1) (fact7 branchAxiom1) (fact78 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic52 _ _ (fact80 branchAxiom1) («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ (fact79 branchAxiom1) (fact81 branchAxiom1) («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic4 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic65 _ _ _ _ (fact83 branchAxiom1) (fact14 branchAxiom1) (fact51 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) :=
  propLogic2 _ _ _ (fact82 branchAxiom1) (fact84 branchAxiom1) («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic50 _ _ _ _ _ (fact5 branchAxiom1) (fact14 branchAxiom1) (fact18 branchAxiom1) (fact63 branchAxiom1) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h4 := h4))
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic10 _ _ (fact86 branchAxiom1) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic11 _ _ _ (fact87 branchAxiom1) («conditional_rule.sum-extremally-disconnected» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic11 _ _ _ (fact86 branchAxiom1) («conditional_rule.sum-f-space» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 _ _ (fact39 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact90 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 _ _ (fact42 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) := by
  have h163 : (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) → (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))
  have h156 : ¬(∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) := propLogic57 (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) (fact91 branchAxiom1) (fact92 branchAxiom1) h163
  exact h156
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic80 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact93 branchAxiom1) («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool)))
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder) :=
  propLogic80 _ _ _ _ _ (fact4 branchAxiom1) (fact5 branchAxiom1) (fact94 branchAxiom1) («conditional_rule.sum-linearly-orderable-compact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic38 _ _ _ (fact62 branchAxiom1) (fact29 branchAxiom1) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic11 _ _ _ (fact96 branchAxiom1) («conditional_rule.sum-dyadic» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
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
  have h172 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic31 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fact13 branchAxiom1) (fact29 branchAxiom1) h173
  exact h172
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 _ _ (fact98 branchAxiom1) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic11 _ _ _ (fact99 branchAxiom1) («conditional_rule.sum-eberlein-compact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic11 _ _ _ (fact98 branchAxiom1) («conditional_rule.sum-corson-compact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  have h180 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h180
  have _h179 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  have _h181 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic39 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
end conditionalProof107
open conditionalProof107 in
theorem conditionalWitness107 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (T2Space (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(Finite (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Countable (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Cardinal.mk (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∀ S : Set (Set (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(FrechetUrysohnSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(SequentialSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.RadialSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (SeqCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PerfectlyNormalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompletelyNormalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (ZeroDimensionalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(ExtremallyDisconnected (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) :=
  ⟨(fact6 branchAxiom1), (fact15 branchAxiom1), (fact19 branchAxiom1), (fact25 branchAxiom1), (fact27 branchAxiom1), (fact28 branchAxiom1), (fact30 branchAxiom1), (fact24 branchAxiom1), (fact31 branchAxiom1), (fact32 branchAxiom1), (fact36 branchAxiom1), (fact37 branchAxiom1), (fact38 branchAxiom1), (fact45 branchAxiom1), (fact53 branchAxiom1), (fact55 branchAxiom1), (fact64 branchAxiom1), (fact67 branchAxiom1), (fact68 branchAxiom1), (fact70 branchAxiom1), (fact72 branchAxiom1), (fact76 branchAxiom1), (fact85 branchAxiom1), (fact88 branchAxiom1), (fact89 branchAxiom1), (fact95 branchAxiom1), (fact97 branchAxiom1), (fact100 branchAxiom1), (fact101 branchAxiom1), (fact102 branchAxiom1)⟩

namespace conditionalProof124
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.t2Space
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic3 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  have _h5 : Nonempty (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := inferInstance
  propLogic3 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space Circle :=
  propLogic4 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space Circle :=
  propLogic3 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint Circle :=
  have _h12 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic3 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Circle)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.compactSpace
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace Circle := TopologyByExample.Circle.compactSpace
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)) :=
  propLogic97 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact7 branchAxiom1) (fact8 branchAxiom1) («conditional_rule.wedge-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)) :=
  propLogic98 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact0 branchAxiom1) (fact4 branchAxiom1) («conditional_rule.wedge-t2» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.ConnectedFedorchuk.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic55 _ _ _ _ (fact7 branchAxiom1) (fact0 branchAxiom1) (fact11 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic8 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic103 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact13 branchAxiom1) («conditional_rule.wedge-second-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic10 _ _ (fact14 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)) :=
  propLogic98 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact1 branchAxiom1) (fact5 branchAxiom1) («conditional_rule.wedge-t1» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace Circle :=
  propLogic4 _ _ (fact17 branchAxiom1) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology Circle) :=
  propLogic38 _ _ _ (fact8 branchAxiom1) (fact19 branchAxiom1) (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (Circle)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  propLogic21 _ _ _ (fact18 branchAxiom1) (fact20 branchAxiom1) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Circle)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic99 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact21 branchAxiom1) («conditional_rule.wedge-totally-path-disconnected» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic31 _ _ _ (fact16 branchAxiom1) (fact22 branchAxiom1) (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)) ≤ Cardinal.continuum) :=
  propLogic107 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact11 branchAxiom1) («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace Circle :=
  propLogic4 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic4 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SecondCountableTopology Circle :=
  propLogic14 _ _ _ (fact26 branchAxiom1) (fact27 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogic4 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Circle)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)) :=
  propLogic98 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact25 branchAxiom1) (fact29 branchAxiom1) («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic8 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic103 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact31 branchAxiom1) («conditional_rule.wedge-metrizable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic4 _ _ (fact33 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace Circle :=
  propLogic4 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Circle)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)) :=
  propLogic98 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact34 branchAxiom1) (fact35 branchAxiom1) («conditional_rule.wedge-separable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact34 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.DyadicSpace Circle :=
  propLogic14 _ _ _ (fact8 branchAxiom1) (fact3 branchAxiom1) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact38 branchAxiom1) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (Circle)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic97 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact37 branchAxiom1) (fact39 branchAxiom1) («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic107 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact12 branchAxiom1) («conditional_rule.wedge-first-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic73 _ _ _ _ (fact0 branchAxiom1) (fact25 branchAxiom1) (fact11 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic10 _ _ (fact42 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic107 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact43 branchAxiom1) («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic103 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact42 branchAxiom1) («conditional_rule.wedge-sequential» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic3 _ _ (fact33 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace Circle :=
  propLogic3 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Circle)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace Circle :=
  propLogic3 _ _ (fact47 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Circle)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)) :=
  propLogic97 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact46 branchAxiom1) (fact48 branchAxiom1) («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic75 _ _ _ _ (fact0 branchAxiom1) (fact34 branchAxiom1) (fact11 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic103 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact50 branchAxiom1) («conditional_rule.wedge-radial» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic10 _ _ (fact13 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := TopologyByExample.ConnectedFedorchuk.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic76 _ _ _ (fact52 branchAxiom1) (fact53 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic103 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact54 branchAxiom1) («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence Circle :=
  propLogic82 _ _ _ (fact38 branchAxiom1) (fact19 branchAxiom1) (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Circle)) (h2 := h2))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)) :=
  propLogic105 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact56 branchAxiom1) («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.completelyNormalSpace
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic25 _ _ (fact58 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace Circle :=
  propLogic4 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace Circle :=
  propLogic3 _ _ (fact60 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat Circle) :=
  propLogic25 _ _ (fact61 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (Circle)))
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic106 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact59 branchAxiom1) (fact62 branchAxiom1) («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic4 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic30 _ _ _ (fact64 branchAxiom1) (fact12 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic103 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact65 branchAxiom1) («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic4 _ _ (fact58 branchAxiom1) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic79 _ _ _ _ _ (fact37 branchAxiom1) (fact67 branchAxiom1) (fact1 branchAxiom1) (fact65 branchAxiom1) (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic103 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact68 branchAxiom1) («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)) :=
  propLogic97 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact58 branchAxiom1) (fact61 branchAxiom1) («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)) :=
  propLogic98 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact33 branchAxiom1) (fact47 branchAxiom1) («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic44 _ _ _ (fact17 branchAxiom1) (fact20 branchAxiom1) (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)))
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic99 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact72 branchAxiom1) («conditional_rule.wedge-scattered» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace Circle) :=
  propLogic123 _ _ _ _ _ (fact8 branchAxiom1) (fact4 branchAxiom1) (fact3 branchAxiom1) (fact74 branchAxiom1) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic99 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact75 branchAxiom1) («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic8 _ _ (fact77 branchAxiom1) (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace Circle) :=
  propLogic8 _ _ (fact78 branchAxiom1) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic99 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact79 branchAxiom1) («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic31 _ _ _ (fact10 branchAxiom1) (fact80 branchAxiom1) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))))
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace Circle :=
  propLogic4 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace Circle :=
  propLogic4 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace Circle :=
  propLogic5 _ _ _ (fact82 branchAxiom1) (fact83 branchAxiom1) (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle)))
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace Circle) :=
  propLogic66 _ _ _ _ (fact84 branchAxiom1) (fact4 branchAxiom1) (fact56 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (Circle)))
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic108 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact85 branchAxiom1) («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)) _ o.toPreorder) := by
  have h152 : (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)) _ o.toPreorder) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))
  have h151 : ¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)) _ o.toPreorder) := propLogic57 (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)) _ o.toPreorder) (fact40 branchAxiom1) (fact41 branchAxiom1) h152
  exact h151
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic38 _ _ _ (fact70 branchAxiom1) (fact32 branchAxiom1) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))))
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic37 _ _ _ (fact25 branchAxiom1) (fact11 branchAxiom1) (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic8 _ _ (fact89 branchAxiom1) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic107 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact90 branchAxiom1) («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  propLogic107 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact89 branchAxiom1) («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.preconnectedSpace
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic4 _ _ (fact94 branchAxiom1) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace Circle :=
  propLogic3 _ _ (fact95 branchAxiom1) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)) :=
  propLogic97 _ _ _ _ _ (fact2 branchAxiom1) (fact6 branchAxiom1) (fact93 branchAxiom1) (fact96 branchAxiom1) («conditional_rule.wedge-connected» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (Circle)))
end conditionalProof124
open conditionalProof124 in
theorem conditionalWitness124 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) ∧ (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) ∧ (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) ∧ (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))) ∧ (¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) ∧ (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (Circle))) :=
  ⟨(fact9 branchAxiom1), (fact10 branchAxiom1), (fact15 branchAxiom1), (fact23 branchAxiom1), (fact24 branchAxiom1), (fact30 branchAxiom1), (fact32 branchAxiom1), (fact36 branchAxiom1), (fact40 branchAxiom1), (fact41 branchAxiom1), (fact44 branchAxiom1), (fact45 branchAxiom1), (fact49 branchAxiom1), (fact51 branchAxiom1), (fact55 branchAxiom1), (fact57 branchAxiom1), (fact63 branchAxiom1), (fact66 branchAxiom1), (fact69 branchAxiom1), (fact70 branchAxiom1), (fact71 branchAxiom1), (fact73 branchAxiom1), (fact76 branchAxiom1), (fact81 branchAxiom1), (fact86 branchAxiom1), (fact87 branchAxiom1), (fact88 branchAxiom1), (fact91 branchAxiom1), (fact92 branchAxiom1), (fact97 branchAxiom1)⟩

theorem conditional128_contextAxiom0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SuslinLine.ExistsBinarySouslinTree := by
  classical
  have h2 : (TopologyByExample.OrdinalCombinatorics.Diamond) → (TopologyByExample.SuslinLine.ExistsBinarySouslinTree) := TopologyByExample.SetTheory.existsBinarySouslinTree_of_diamond
  have h1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree := by tauto
  exact h1
assert_standard_axioms conditional128_contextAxiom0
namespace conditionalProof128
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.t2Space
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic3 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  have _h5 : Nonempty (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := inferInstance
  propLogic3 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) :=
  propLogic3 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) :=
  have _h10 : Nonempty (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) := inferInstance
  propLogic3 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.compactSpace
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic138 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact6 branchAxiom1) (fact7 branchAxiom1) («conditional_rule.wedge-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic120 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact0 branchAxiom1) (fact3 branchAxiom1) («conditional_rule.wedge-t2» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) := by exact TopologyByExample.SuslinProductCone.interval_not_separable (conditional128_contextAxiom0 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic35 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact11 branchAxiom1) («conditional_rule.wedge-second-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic10 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic35 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact10 branchAxiom1) («conditional_rule.wedge-separable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic10 _ _ (fact14 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.ConnectedFedorchuk.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) ≤ Cardinal.continuum) :=
  propLogic139 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact16 branchAxiom1) («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) :=
  propLogic4 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) :=
  propLogic14 _ _ _ (fact19 branchAxiom1) (fact20 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) ≤ Cardinal.continuum :=
  propLogic15 _ _ _ _ (fact7 branchAxiom1) (fact3 branchAxiom1) (fact21 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) :=
  propLogic19 _ _ _ _ (fact7 branchAxiom1) (fact3 branchAxiom1) (fact22 branchAxiom1) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) (h3 := h3))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic120 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact18 branchAxiom1) (fact23 branchAxiom1) («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic30 _ _ _ (fact19 branchAxiom1) (fact11 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact25 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic35 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact26 branchAxiom1) («conditional_rule.wedge-metrizable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic4 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact29 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) :=
  propLogic4 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LindelofSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) :=
  propLogic3 _ _ (fact31 branchAxiom1) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : HereditarilyLindelofSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) :=
  propLogic5 _ _ _ (fact32 branchAxiom1) (fact20 branchAxiom1) (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact33 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic138 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact30 branchAxiom1) (fact34 branchAxiom1) («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic55 _ _ _ _ (fact6 branchAxiom1) (fact0 branchAxiom1) (fact16 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic139 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact36 branchAxiom1) («conditional_rule.wedge-first-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic73 _ _ _ _ (fact0 branchAxiom1) (fact18 branchAxiom1) (fact16 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic10 _ _ (fact38 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic139 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact39 branchAxiom1) («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic80 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact38 branchAxiom1) («conditional_rule.wedge-sequential» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic3 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) :=
  propLogic4 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) :=
  propLogic4 _ _ (fact43 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) :=
  propLogic3 _ _ (fact44 branchAxiom1) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic138 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact42 branchAxiom1) (fact45 branchAxiom1) («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic75 _ _ _ _ (fact0 branchAxiom1) (fact29 branchAxiom1) (fact16 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic80 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact47 branchAxiom1) («conditional_rule.wedge-radial» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic8 _ _ (fact36 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic10 _ _ (fact49 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := TopologyByExample.ConnectedFedorchuk.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic76 _ _ _ (fact50 branchAxiom1) (fact51 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic80 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact52 branchAxiom1) («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) _ o.toPreorder := by exact TopologyByExample.CompactHausdorff.compactSuslinInterval_linearlyOrderable (conditional128_contextAxiom0 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) := by
  first
  | infer_instance
  |
    have h94 : (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) _ o.toPreorder) → (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) → (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)
      intro h1 h2
      let : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))
    have h93 : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) := propLogic17 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) _ o.toPreorder) (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) (fact54 branchAxiom1) (fact19 branchAxiom1) h94
    exact h93
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) :=
  propLogic23 _ _ _ (fact55 branchAxiom1) (fact56 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) (h2 := h2))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic140 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact57 branchAxiom1) («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.completelyNormalSpace
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic25 _ _ (fact59 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) :=
  propLogic3 _ _ (fact20 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic25 _ _ (fact61 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic141 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact60 branchAxiom1) (fact62 branchAxiom1) («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic4 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic30 _ _ _ (fact64 branchAxiom1) (fact36 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic80 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact65 branchAxiom1) («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic4 _ _ (fact59 branchAxiom1) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic79 _ _ _ _ _ (fact30 branchAxiom1) (fact67 branchAxiom1) (fact1 branchAxiom1) (fact65 branchAxiom1) (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic80 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact68 branchAxiom1) («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic138 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact59 branchAxiom1) (fact61 branchAxiom1) («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic35 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact71 branchAxiom1) («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic49 _ _ _ _ _ (fact7 branchAxiom1) (fact3 branchAxiom1) (fact21 branchAxiom1) (fact73 branchAxiom1) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic35 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact74 branchAxiom1) («conditional_rule.wedge-scattered» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic30 _ _ _ (fact76 branchAxiom1) (fact77 branchAxiom1) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic35 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact78 branchAxiom1) («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact25 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic30 _ _ _ (fact76 branchAxiom1) (fact80 branchAxiom1) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic8 _ _ (fact81 branchAxiom1) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic35 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact82 branchAxiom1) («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic31 _ _ _ (fact9 branchAxiom1) (fact83 branchAxiom1) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))))
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic50 _ _ _ _ _ (fact7 branchAxiom1) (fact3 branchAxiom1) (fact56 branchAxiom1) (fact62 branchAxiom1) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) (h4 := h4))
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic142 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact85 branchAxiom1) («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) _ o.toPreorder) := by
  have h152 : (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) _ o.toPreorder) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
  have h151 : ¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) _ o.toPreorder) := propLogic57 (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) _ o.toPreorder) (fact35 branchAxiom1) (fact37 branchAxiom1) h152
  exact h151
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic38 _ _ _ (fact70 branchAxiom1) (fact27 branchAxiom1) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))))
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) := by
  have h158 : (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) → (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) → (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) _ o.toPreorder) → (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) := h1
    let : PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))
  have h157 : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) := propLogic72 (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)) _ o.toPreorder) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) (fact76 branchAxiom1) (fact54 branchAxiom1) (fact10 branchAxiom1) h158
  exact h157
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic8 _ _ (fact89 branchAxiom1) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic143 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact90 branchAxiom1) («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  propLogic143 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact89 branchAxiom1) («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.preconnectedSpace
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) :=
  propLogic138 _ _ _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fact93 branchAxiom1) (fact76 branchAxiom1) («conditional_rule.wedge-connected» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))
end conditionalProof128
open conditionalProof128 in
theorem conditionalWitness128 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) ∧ (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) ∧ (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (TopologyByExample.SuslinProductCone.Interval (conditional128_contextAxiom0 branchAxiom1)))) :=
  ⟨(fact8 branchAxiom1), (fact9 branchAxiom1), (fact13 branchAxiom1), (fact15 branchAxiom1), (fact17 branchAxiom1), (fact24 branchAxiom1), (fact27 branchAxiom1), (fact14 branchAxiom1), (fact35 branchAxiom1), (fact37 branchAxiom1), (fact40 branchAxiom1), (fact41 branchAxiom1), (fact46 branchAxiom1), (fact48 branchAxiom1), (fact53 branchAxiom1), (fact58 branchAxiom1), (fact63 branchAxiom1), (fact66 branchAxiom1), (fact69 branchAxiom1), (fact70 branchAxiom1), (fact72 branchAxiom1), (fact75 branchAxiom1), (fact79 branchAxiom1), (fact84 branchAxiom1), (fact86 branchAxiom1), (fact87 branchAxiom1), (fact88 branchAxiom1), (fact91 branchAxiom1), (fact92 branchAxiom1), (fact94 branchAxiom1)⟩

theorem conditional132_contextAxiom0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SuslinLine.ExistsBinarySouslinTree := by
  classical
  have h2 : (TopologyByExample.OrdinalCombinatorics.Diamond) → (TopologyByExample.SuslinLine.ExistsBinarySouslinTree) := TopologyByExample.SetTheory.existsBinarySouslinTree_of_diamond
  have h1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree := by tauto
  exact h1
assert_standard_axioms conditional132_contextAxiom0
namespace conditionalProof132
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic1 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) :=
  propLogic3 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) :=
  have _h7 : Nonempty (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) := inferInstance
  propLogic3 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.compactSpace
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  have _h10 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  propLogic4 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic40 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact5 branchAxiom1) (fact6 branchAxiom1) («conditional_rule.wedge-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.t2Space
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic4 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic41 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact9 branchAxiom1) (fact1 branchAxiom1) («conditional_rule.wedge-t2» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) := by exact TopologyByExample.SuslinProductCone.interval_not_separable (conditional132_contextAxiom0 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic42 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact12 branchAxiom1) («conditional_rule.wedge-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic10 _ _ (fact13 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic42 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact11 branchAxiom1) («conditional_rule.wedge-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic10 _ _ (fact15 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.Fedorchuk.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) ≤ Cardinal.continuum) :=
  propLogic104 _ _ (fact17 branchAxiom1) («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) ≤ Cardinal.continuum) :=
  propLogic117 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact18 branchAxiom1) («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic52 _ _ (fact20 branchAxiom1) («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) :=
  propLogic4 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) :=
  propLogic14 _ _ _ (fact22 branchAxiom1) (fact23 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) ≤ Cardinal.continuum :=
  propLogic15 _ _ _ _ (fact6 branchAxiom1) (fact1 branchAxiom1) (fact24 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) :=
  propLogic19 _ _ _ _ (fact6 branchAxiom1) (fact1 branchAxiom1) (fact25 branchAxiom1) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) (h3 := h3))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic41 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact21 branchAxiom1) (fact26 branchAxiom1) («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic30 _ _ _ (fact22 branchAxiom1) (fact12 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic42 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact29 branchAxiom1) («conditional_rule.wedge-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 _ _ (fact31 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Fedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact32 branchAxiom1) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic52 _ _ (fact33 branchAxiom1) («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) :=
  propLogic4 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LindelofSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) :=
  propLogic3 _ _ (fact35 branchAxiom1) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : HereditarilyLindelofSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) :=
  propLogic5 _ _ _ (fact36 branchAxiom1) (fact23 branchAxiom1) (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact37 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic40 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact34 branchAxiom1) (fact38 branchAxiom1) («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic55 _ _ _ _ (fact4 branchAxiom1) (fact8 branchAxiom1) (fact17 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) :=
  propLogic104 _ _ (fact40 branchAxiom1) («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic117 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact41 branchAxiom1) («conditional_rule.wedge-first-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic73 _ _ _ _ (fact8 branchAxiom1) (fact20 branchAxiom1) (fact17 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic10 _ _ (fact43 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) :=
  propLogic102 _ _ (fact44 branchAxiom1) («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic117 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact45 branchAxiom1) («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) :=
  propLogic104 _ _ (fact43 branchAxiom1) («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic43 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact47 branchAxiom1) («conditional_rule.wedge-sequential» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic3 _ _ (fact31 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic115 _ _ _ _ (fact4 branchAxiom1) (fact8 branchAxiom1) (fact49 branchAxiom1) («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) :=
  propLogic4 _ _ (fact24 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) :=
  propLogic4 _ _ (fact51 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) :=
  propLogic3 _ _ (fact52 branchAxiom1) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic40 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact50 branchAxiom1) (fact53 branchAxiom1) («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic75 _ _ _ _ (fact8 branchAxiom1) (fact32 branchAxiom1) (fact17 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) :=
  propLogic102 _ _ (fact55 branchAxiom1) («conditional_rule.uniform-cone-radial-reflection» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic43 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact56 branchAxiom1) («conditional_rule.wedge-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 _ _ (fact40 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic10 _ _ (fact58 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk.Space branchAxiom1)) := TopologyByExample.Fedorchuk.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic76 _ _ _ (fact59 branchAxiom1) (fact60 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) :=
  propLogic104 _ _ (fact61 branchAxiom1) («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic43 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact62 branchAxiom1) («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) _ o.toPreorder := by exact TopologyByExample.CompactHausdorff.compactSuslinInterval_linearlyOrderable (conditional132_contextAxiom0 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) := by
  first
  | infer_instance
  |
    have h114 : (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) _ o.toPreorder) → (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) → (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)
      intro h1 h2
      let : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))
    have h113 : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) := propLogic17 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) _ o.toPreorder) (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) (fact64 branchAxiom1) (fact22 branchAxiom1) h114
    exact h113
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) :=
  propLogic23 _ _ _ (fact65 branchAxiom1) (fact66 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) (h2 := h2))
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic46 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact67 branchAxiom1) («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.completelyNormalSpace
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic25 _ _ (fact69 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) :=
  propLogic104 _ _ (fact70 branchAxiom1) («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) :=
  propLogic3 _ _ (fact23 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic25 _ _ (fact72 branchAxiom1) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic47 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact71 branchAxiom1) (fact73 branchAxiom1) («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic30 _ _ _ (fact75 branchAxiom1) (fact40 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) :=
  propLogic104 _ _ (fact76 branchAxiom1) («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic43 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact77 branchAxiom1) («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) :=
  propLogic9 _ _ (fact76 branchAxiom1) («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) :=
  propLogic37 _ _ _ (fact9 branchAxiom1) (fact79 branchAxiom1) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))))
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic43 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact80 branchAxiom1) («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic117 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact79 branchAxiom1) («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic42 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact83 branchAxiom1) («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic49 _ _ _ _ _ (fact6 branchAxiom1) (fact1 branchAxiom1) (fact24 branchAxiom1) (fact85 branchAxiom1) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic42 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact86 branchAxiom1) («conditional_rule.wedge-scattered» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic30 _ _ _ (fact88 branchAxiom1) (fact89 branchAxiom1) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic42 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact90 branchAxiom1) («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic10 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic30 _ _ _ (fact88 branchAxiom1) (fact92 branchAxiom1) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic8 _ _ (fact93 branchAxiom1) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic42 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact94 branchAxiom1) («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic31 _ _ _ (fact10 branchAxiom1) (fact95 branchAxiom1) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))))
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic50 _ _ _ _ _ (fact6 branchAxiom1) (fact1 branchAxiom1) (fact66 branchAxiom1) (fact73 branchAxiom1) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) (h4 := h4))
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic51 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact97 branchAxiom1) («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) _ o.toPreorder) := by
  have h176 : (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) _ o.toPreorder) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
  have h175 : ¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) _ o.toPreorder) (fact82 branchAxiom1) h176
  exact h175
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic32 _ _ _ (fact27 branchAxiom1) (fact15 branchAxiom1) (fun _ _ ↦ «conditional_rule.dyadic-weight-at-most-c-implies-separable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))))
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) := by
  have h182 : (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) → (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) → (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) _ o.toPreorder) → (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) := h1
    let : PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))
  have h181 : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) := propLogic72 (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)) _ o.toPreorder) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) (fact88 branchAxiom1) (fact64 branchAxiom1) (fact11 branchAxiom1) h182
  exact h181
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic8 _ _ (fact101 branchAxiom1) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic48 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact102 branchAxiom1) («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  propLogic48 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact101 branchAxiom1) («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic1 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic3 _ _ (fact105 branchAxiom1) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))))
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) :=
  propLogic40 _ _ _ _ _ (fact0 branchAxiom1) (fact3 branchAxiom1) (fact106 branchAxiom1) (fact88 branchAxiom1) («conditional_rule.wedge-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))
end conditionalProof132
open conditionalProof132 in
theorem conditionalWitness132 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) ∧ (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) ∧ (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.SuslinProductCone.Interval (conditional132_contextAxiom0 branchAxiom1)))) :=
  ⟨(fact7 branchAxiom1), (fact10 branchAxiom1), (fact14 branchAxiom1), (fact16 branchAxiom1), (fact19 branchAxiom1), (fact27 branchAxiom1), (fact30 branchAxiom1), (fact15 branchAxiom1), (fact39 branchAxiom1), (fact42 branchAxiom1), (fact46 branchAxiom1), (fact48 branchAxiom1), (fact54 branchAxiom1), (fact57 branchAxiom1), (fact63 branchAxiom1), (fact68 branchAxiom1), (fact74 branchAxiom1), (fact78 branchAxiom1), (fact81 branchAxiom1), (fact82 branchAxiom1), (fact84 branchAxiom1), (fact87 branchAxiom1), (fact91 branchAxiom1), (fact96 branchAxiom1), (fact98 branchAxiom1), (fact99 branchAxiom1), (fact100 branchAxiom1), (fact103 branchAxiom1), (fact104 branchAxiom1), (fact107 branchAxiom1)⟩

namespace conditionalProof155
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.t2Space
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Finite TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic95 _ _ (fact2 branchAxiom1 branchAxiom2) (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T1Space TopologyByExample.CantorCubeOmegaOne.Space :=
  propLogic3 _ _ (fact1 branchAxiom1 branchAxiom2) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : NormalSpace TopologyByExample.CantorCubeOmegaOne.Space :=
  propLogic14 _ _ _ (fact0 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2) (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.dyadicSpace
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) := TopologyByExample.CantorCubeOmegaOne.not_metrizableSpace
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic94 _ _ _ (fact6 branchAxiom1 branchAxiom2) (fact7 branchAxiom1 branchAxiom2) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 _ _ (fact8 branchAxiom1 branchAxiom2) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Countable TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic124 _ _ _ _ (fact4 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2) (fact9 branchAxiom1 branchAxiom2) (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space ≤ Cardinal.continuum :=
  (TopologyByExample.CantorCubeOmegaOne.cardinalityAtMostContinuum_of_two_pow_aleph_one) branchAxiom2
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.separableSpace
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact13 branchAxiom1 branchAxiom2) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic92 _ _ _ (fact6 branchAxiom1 branchAxiom2) (fact7 branchAxiom1 branchAxiom2) (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic30 _ _ _ (fact6 branchAxiom1 branchAxiom2) (fact7 branchAxiom1 branchAxiom2) (fun _ _ ↦ «conditional_rule.dyadic-radial-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic10 _ _ (fact16 branchAxiom1 branchAxiom2) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic94 _ _ _ (fact6 branchAxiom1 branchAxiom2) (fact7 branchAxiom1 branchAxiom2) (fun _ _ ↦ «conditional_rule.dyadic-countable-tightness-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SequentialSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 _ _ (fact18 branchAxiom1 branchAxiom2) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space :=
  (TopologyByExample.CantorCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one) branchAxiom1
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeOmegaOne.Space) :=
  have _h29 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) := TopologyByExample.CardinalCharacteristics.splittingNumber_eq_aleph_one_of_ch
  have h28 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1) := by
    classical
    tauto
  (TopologyByExample.CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch) h28
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic37 _ _ _ (fact1 branchAxiom1 branchAxiom2) (fact8 branchAxiom1 branchAxiom2) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 _ _ (fact18 branchAxiom1 branchAxiom2) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic44 _ _ _ (fact6 branchAxiom1 branchAxiom2) (fact10 branchAxiom1 branchAxiom2) (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ZeroDimensionalSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic25 _ _ (fact2 branchAxiom1 branchAxiom2) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic32 _ _ _ (fact1 branchAxiom1 branchAxiom2) (fact26 branchAxiom1 branchAxiom2) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompletelyRegularSpace TopologyByExample.CantorCubeOmegaOne.Space :=
  propLogic3 _ _ (fact25 branchAxiom1 branchAxiom2) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic66 _ _ _ _ (fact28 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2) (fact2 branchAxiom1 branchAxiom2) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeOmegaOne.Space, @OrderTopology TopologyByExample.CantorCubeOmegaOne.Space _ o.toPreorder) := by
  have h45 : (∃ o : LinearOrder TopologyByExample.CantorCubeOmegaOne.Space, @OrderTopology TopologyByExample.CantorCubeOmegaOne.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CantorCubeOmegaOne.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space)
  have h44 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeOmegaOne.Space, @OrderTopology TopologyByExample.CantorCubeOmegaOne.Space _ o.toPreorder) := propLogic8 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (∃ o : LinearOrder TopologyByExample.CantorCubeOmegaOne.Space, @OrderTopology TopologyByExample.CantorCubeOmegaOne.Space _ o.toPreorder) (fact8 branchAxiom1 branchAxiom2) h45
  exact h44
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic38 _ _ _ (fact14 branchAxiom1 branchAxiom2) (fact7 branchAxiom1 branchAxiom2) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (h2 := h2))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic32 _ _ _ (fact13 branchAxiom1 branchAxiom2) (fact7 branchAxiom1 branchAxiom2) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PreconnectedSpace TopologyByExample.CantorCubeOmegaOne.Space) := TopologyByExample.CantorCubeOmegaOne.not_preconnectedSpace
end conditionalProof155
open conditionalProof155 in
theorem conditionalWitness155 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : (CompactSpace TopologyByExample.CantorCubeOmegaOne.Space) ∧ (T2Space TopologyByExample.CantorCubeOmegaOne.Space) ∧ (¬(Finite TopologyByExample.CantorCubeOmegaOne.Space)) ∧ (¬(Countable TopologyByExample.CantorCubeOmegaOne.Space)) ∧ (Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeOmegaOne.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) ∧ (∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.CantorCubeOmegaOne.Space)) ∧ (¬(SequentialSpace TopologyByExample.CantorCubeOmegaOne.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space)) ∧ (SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeOmegaOne.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeOmegaOne.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeOmegaOne.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeOmegaOne.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.CantorCubeOmegaOne.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.CantorCubeOmegaOne.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CantorCubeOmegaOne.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CantorCubeOmegaOne.Space, @OrderTopology TopologyByExample.CantorCubeOmegaOne.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeOmegaOne.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeOmegaOne.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.CantorCubeOmegaOne.Space)) :=
  ⟨(fact0 branchAxiom1 branchAxiom2), (fact1 branchAxiom1 branchAxiom2), (fact3 branchAxiom1 branchAxiom2), (fact10 branchAxiom1 branchAxiom2), (fact11 branchAxiom1 branchAxiom2), (fact12 branchAxiom1 branchAxiom2), (fact7 branchAxiom1 branchAxiom2), (fact13 branchAxiom1 branchAxiom2), (fact14 branchAxiom1 branchAxiom2), (fact15 branchAxiom1 branchAxiom2), (fact17 branchAxiom1 branchAxiom2), (fact19 branchAxiom1 branchAxiom2), (fact18 branchAxiom1 branchAxiom2), (fact16 branchAxiom1 branchAxiom2), (fact20 branchAxiom1 branchAxiom2), (fact2 branchAxiom1 branchAxiom2), (fact21 branchAxiom1 branchAxiom2), (fact9 branchAxiom1 branchAxiom2), (fact22 branchAxiom1 branchAxiom2), (fact8 branchAxiom1 branchAxiom2), (fact23 branchAxiom1 branchAxiom2), (fact24 branchAxiom1 branchAxiom2), (fact25 branchAxiom1 branchAxiom2), (fact27 branchAxiom1 branchAxiom2), (fact29 branchAxiom1 branchAxiom2), (fact30 branchAxiom1 branchAxiom2), (fact6 branchAxiom1 branchAxiom2), (fact31 branchAxiom1 branchAxiom2), (fact32 branchAxiom1 branchAxiom2), (fact33 branchAxiom1 branchAxiom2)⟩

namespace conditionalProof163
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : CompactSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  have _h2 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic4 _ _ (fact0 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : T2Space TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.t2Space
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : T2Space (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic4 _ _ (fact2 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.dyadicSpace
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) := TopologyByExample.CantorCubeOmegaOne.not_metrizableSpace
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic92 _ _ _ (fact4 branchAxiom1 branchAxiom2 branchAxiom3) (fact5 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(SecondCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 _ _ (fact6 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic102 _ _ (fact7 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Finite (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic10 _ _ (fact8 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ZeroDimensionalSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : CompletelyRegularSpace TopologyByExample.CantorCubeOmegaOne.Space :=
  propLogic3 _ _ (fact10 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic119 _ _ (fact11 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  have _h20 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic39 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Countable (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic38 _ _ _ (fact12 branchAxiom1 branchAxiom2 branchAxiom3) (fact13 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space ≤ Cardinal.continuum) :=
  (TopologyByExample.CantorCubeOmegaOne.not_cardinalityAtMostContinuum_of_two_pow_aleph_one_ne) branchAxiom3
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) ≤ Cardinal.continuum) :=
  propLogic104 _ _ (fact15 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic52 _ _ (fact17 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic102 _ _ (fact5 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.separableSpace
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic52 _ _ (fact20 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ (fact20 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic52 _ _ (fact22 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ (fact6 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic30 _ _ _ (fact4 branchAxiom1 branchAxiom2 branchAxiom3) (fact5 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ _ ↦ «conditional_rule.dyadic-radial-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic10 _ _ (fact25 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic102 _ _ (fact26 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(SequentialSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic73 _ _ _ _ (fact2 branchAxiom1 branchAxiom2 branchAxiom3) (fact17 branchAxiom1 branchAxiom2 branchAxiom3) (fact15 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ (fact28 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic94 _ _ _ (fact4 branchAxiom1 branchAxiom2 branchAxiom3) (fact5 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ _ ↦ «conditional_rule.dyadic-countable-tightness-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic111 _ _ _ _ (fact0 branchAxiom1 branchAxiom2 branchAxiom3) (fact2 branchAxiom1 branchAxiom2 branchAxiom3) (fact30 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic102 _ _ (fact30 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space :=
  (TopologyByExample.CantorCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one) branchAxiom1
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic52 _ _ (fact33 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  have _h58 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic1 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeOmegaOne.Space) :=
  (TopologyByExample.CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch) branchAxiom2
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ (fact36 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic94 _ _ _ (fact4 branchAxiom1 branchAxiom2 branchAxiom3) (fact5 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 _ _ (fact38 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ (fact39 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic102 _ _ (fact38 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic37 _ _ _ (fact3 branchAxiom1 branchAxiom2 branchAxiom3) (fact41 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 _ _ (fact30 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ (fact43 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  have _h78 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic39 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  have _h82 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic39 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic10 _ _ (fact46 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Finite TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic95 _ _ (fact48 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) _ o.toPreorder) :=
  propLogic102 _ _ (fact49 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic4 _ _ (fact4 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ ↦ «conditional_rule.uniform-cone-dyadic» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic38 _ _ _ (fact22 branchAxiom1 branchAxiom2 branchAxiom3) (fact5 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (h2 := h2))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ (fact52 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic32 _ _ _ (fact20 branchAxiom1 branchAxiom2 branchAxiom3) (fact5 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ (fact54 branchAxiom1 branchAxiom2 branchAxiom3) («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic1 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic3 _ _ (fact56 branchAxiom1 branchAxiom2 branchAxiom3) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))))
end conditionalProof163
open conditionalProof163 in
theorem conditionalWitness163 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (T2Space (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  ⟨(fact1 branchAxiom1 branchAxiom2 branchAxiom3), (fact3 branchAxiom1 branchAxiom2 branchAxiom3), (fact9 branchAxiom1 branchAxiom2 branchAxiom3), (fact14 branchAxiom1 branchAxiom2 branchAxiom3), (fact16 branchAxiom1 branchAxiom2 branchAxiom3), (fact18 branchAxiom1 branchAxiom2 branchAxiom3), (fact19 branchAxiom1 branchAxiom2 branchAxiom3), (fact21 branchAxiom1 branchAxiom2 branchAxiom3), (fact23 branchAxiom1 branchAxiom2 branchAxiom3), (fact24 branchAxiom1 branchAxiom2 branchAxiom3), (fact27 branchAxiom1 branchAxiom2 branchAxiom3), (fact29 branchAxiom1 branchAxiom2 branchAxiom3), (fact31 branchAxiom1 branchAxiom2 branchAxiom3), (fact32 branchAxiom1 branchAxiom2 branchAxiom3), (fact34 branchAxiom1 branchAxiom2 branchAxiom3), (fact35 branchAxiom1 branchAxiom2 branchAxiom3), (fact37 branchAxiom1 branchAxiom2 branchAxiom3), (fact40 branchAxiom1 branchAxiom2 branchAxiom3), (fact42 branchAxiom1 branchAxiom2 branchAxiom3), (fact41 branchAxiom1 branchAxiom2 branchAxiom3), (fact44 branchAxiom1 branchAxiom2 branchAxiom3), (fact45 branchAxiom1 branchAxiom2 branchAxiom3), (fact13 branchAxiom1 branchAxiom2 branchAxiom3), (fact47 branchAxiom1 branchAxiom2 branchAxiom3), (fact46 branchAxiom1 branchAxiom2 branchAxiom3), (fact50 branchAxiom1 branchAxiom2 branchAxiom3), (fact51 branchAxiom1 branchAxiom2 branchAxiom3), (fact53 branchAxiom1 branchAxiom2 branchAxiom3), (fact55 branchAxiom1 branchAxiom2 branchAxiom3), (fact57 branchAxiom1 branchAxiom2 branchAxiom3)⟩

end TopologyByExample.Generated.SliceCheckConditionalCompactHausdorff05
