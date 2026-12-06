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
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6ChCorson
public import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
public import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
public import TopologyByExample.Spaces.CompactHausdorffOstaszewski
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.TodorcevicStrongS
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CardinalArithmeticCases
public import TopologyByExample.Theorems.CardinalityBoundCoverage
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
public import TopologyByExample.Theorems.SquareConeArcs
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
# Conditional witness shard 06 for `compact-hausdorff`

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

namespace TopologyByExample.Generated.SliceCheckConditionalCompactHausdorff06
open TopologyByExample.Generated.SliceCheckConditionalCompactHausdorffCore

namespace conditionalProof25
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic1 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.corsonCompactSpace
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic3 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact0 branchAxiom1) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace := by let := TopologyByExample.TodorcevicStrongSSpace.locallyCompactSpace branchAxiom1; infer_instance
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic7 _ _ _ («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact4 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact6 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_lindelofSpace
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic8 (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) (SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Finite TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic10 (Finite TopologyByExample.OnePointTodorcevicStrongS) (SecondCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Finite ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.TodorcevicCorsonCompact.not_ccc
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic8 (∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic10 (Countable ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) (TopologicalSpace.SeparableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.TodorcevicStrongSSpace ≤ Cardinal.continuum := TopologyByExample.todorcevicStrongS_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.OnePointTodorcevicStrongS ≤ Cardinal.continuum :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum := TopologyByExample.TodorcevicCorsonCompact.cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum :=
  propLogic2 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact19 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.todorcevicStrongS_weightAtMostContinuum branchAxiom1
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic20 _ _ _ _ («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact5 branchAxiom1) (fact4 branchAxiom1) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic19 (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h3 := h3)) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact23 branchAxiom1) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic3 (T1Space TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic22 _ _ _ («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact26 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic8 (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(∀ S : Set (Set ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic11 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(FirstCountableTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS := TopologyByExample.onePoint_todorcevicStrongS_frechetUrysohn branchAxiom1
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact32 branchAxiom1) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SequentialSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS) (SequentialSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SequentialSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact35 branchAxiom1) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.todorcevicStrongS_hereditarilySeparable branchAxiom1
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact40 branchAxiom1) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.RadialSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact43 branchAxiom1) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.firstCountableTopology
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SeqCompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic68 _ _ («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic4 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic17 (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact36 branchAxiom1) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SeqCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact47 branchAxiom1) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic4 (FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace) (FrechetUrysohnSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_fullyT4Space branchAxiom1
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic10 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic21 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (FrechetUrysohnSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact51 branchAxiom1) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicStrongSSpace :=
  propLogic45 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicStrongSSpace) (T1Space TopologyByExample.TodorcevicStrongSSpace) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace)) (h2 := h2)) (fact26 branchAxiom1) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic3 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) :=
  propLogic96 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic3 (CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic70 _ _ _ _ («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact59 branchAxiom1) (fact4 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic25 (CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic25 (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic28 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact61 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 (CompactSpace TopologyByExample.OnePointTodorcevicStrongS) (CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic30 (CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (PerfectlyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact64 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.separableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic71 (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact67 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ParacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic8 (TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) (ParacompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact70 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.todorcevicCorsonCompact_hereditarilyParacompact
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic5 (CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact72 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact60 branchAxiom1) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic10 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_scatteredSpace
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.zeroDimensionalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic89 _ _ _ («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact79 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact80 branchAxiom1) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ExtremallyDisconnected TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic32 (ExtremallyDisconnected TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact4 branchAxiom1) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ExtremallyDisconnected TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ExtremallyDisconnected ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic33 _ _ _ _ («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact4 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic34 (CompletelyRegularSpace TopologyByExample.OnePointTodorcevicStrongS) (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (ExtremallyDisconnected TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.FSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (h3 := h3)) (fact86 branchAxiom1) (fact88 branchAxiom1) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact89 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) := by
  have h149 : (∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) := by
    clear * -
    let X : Type _ := TopologyByExample.OnePointTodorcevicStrongS
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)
  have h148 : ¬(∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) := propLogic57 (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) h149 (fact88 branchAxiom1) (fact27 branchAxiom1)
  exact h148
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(∃ o : LinearOrder ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder) :=
  propLogic80 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact0 branchAxiom1) (fact2 branchAxiom1) (fact91 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.scatteredSpace
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_countable
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic36 _ _ («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact95 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.DyadicSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic37 (Countable TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.DyadicSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.ScatteredSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact94 branchAxiom1) (fact96 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact97 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic38 (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (h2 := h2)) (fact88 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact99 branchAxiom1)
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic32 (TopologyByExample.CorsonCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.SeparableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact101 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) (fact102 branchAxiom1)
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PreconnectedSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) :=
  have _h170 : Nonempty TopologyByExample.OnePointTodorcevicStrongS := inferInstance
  have _h171 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
end conditionalProof25
open conditionalProof25 in
theorem conditionalWitness25 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (CompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (T2Space ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(Finite ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) :=
  ⟨(fact3 branchAxiom1), (fact8 branchAxiom1), (fact13 branchAxiom1), (fact17 branchAxiom1), (fact21 branchAxiom1), (fact25 branchAxiom1), (fact29 branchAxiom1), (fact16 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1), (fact34 branchAxiom1), (fact37 branchAxiom1), (fact42 branchAxiom1), (fact45 branchAxiom1), (fact50 branchAxiom1), (fact57 branchAxiom1), (fact63 branchAxiom1), (fact66 branchAxiom1), (fact71 branchAxiom1), (fact74 branchAxiom1), (fact76 branchAxiom1), (fact78 branchAxiom1), (fact82 branchAxiom1), (fact85 branchAxiom1), (fact90 branchAxiom1), (fact92 branchAxiom1), (fact98 branchAxiom1), (fact100 branchAxiom1), (fact103 branchAxiom1), (fact104 branchAxiom1)⟩

namespace conditionalProof26
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic1 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)) :=
  propLogic2 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace := by let := TopologyByExample.TodorcevicStrongSSpace.locallyCompactSpace branchAxiom1; infer_instance
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic7 _ _ _ («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact3 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (T2Space unitInterval) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)) :=
  propLogic2 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact5 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_lindelofSpace
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic8 (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) (SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Finite TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic10 (Finite TopologyByExample.OnePointTodorcevicStrongS) (SecondCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Finite ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) :=
  propLogic13 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic3 (T1Space TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space unitInterval :=
  propLogic3 (T1Space unitInterval) (T2Space unitInterval) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)) :=
  propLogic2 _ _ _ («conditional_rule.sum-t1» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact15 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : LocallyPathConnectedSpace unitInterval :=
  propLogic4 (TopologyByExample.LocallyArcConnectedSpace unitInterval) (LocallyPathConnectedSpace unitInterval) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(DiscreteTopology unitInterval) :=
  propLogic38 (CompactSpace unitInterval) (DiscreteTopology unitInterval) (Finite unitInterval) (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (unitInterval))) (fact1 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic21 (DiscreteTopology unitInterval) (LocallyPathConnectedSpace unitInterval) (TopologyByExample.TotallyPathDisconnectedSpace unitInterval) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval))) (fact19 branchAxiom1) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) :=
  propLogic11 _ _ _ («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) :=
  propLogic31 (Countable ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) (T1Space ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)))) (fact17 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.TodorcevicStrongSSpace ≤ Cardinal.continuum := TopologyByExample.todorcevicStrongS_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.OnePointTodorcevicStrongS ≤ Cardinal.continuum :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology unitInterval :=
  propLogic3 (FirstCountableTopology unitInterval) (TopologicalSpace.MetrizableSpace unitInterval) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk unitInterval ≤ Cardinal.continuum :=
  propLogic15 (Cardinal.mk unitInterval ≤ Cardinal.continuum) (CompactSpace unitInterval) (FirstCountableTopology unitInterval) (T2Space unitInterval) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (unitInterval))) (fact1 branchAxiom1) (fact7 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)) ≤ Cardinal.continuum :=
  propLogic2 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact26 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.todorcevicStrongS_weightAtMostContinuum branchAxiom1
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic20 _ _ _ _ («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact4 branchAxiom1) (fact3 branchAxiom1) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CountablyCompactSpace unitInterval :=
  propLogic4 (CompactSpace unitInterval) (CountablyCompactSpace unitInterval) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (TopologyByExample.SigmaLocallyFiniteBase unitInterval) (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SecondCountableTopology unitInterval :=
  propLogic14 (CountablyCompactSpace unitInterval) (SecondCountableTopology unitInterval) (TopologyByExample.SigmaLocallyFiniteBase unitInterval) (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval))) (fact32 branchAxiom1) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum unitInterval :=
  propLogic4 (SecondCountableTopology unitInterval) (TopologyByExample.WeightAtMostContinuum unitInterval) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (unitInterval))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)) :=
  propLogic2 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact31 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic22 _ _ _ («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact14 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic8 (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) :=
  propLogic13 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.separableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic4 (SecondCountableTopology unitInterval) (TopologicalSpace.SeparableSpace unitInterval) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (unitInterval))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)) :=
  propLogic2 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact41 branchAxiom1) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.DyadicSpace unitInterval :=
  propLogic14 (CompactSpace unitInterval) (TopologyByExample.DyadicSpace unitInterval) (TopologicalSpace.MetrizableSpace unitInterval) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (unitInterval))) (fact1 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace unitInterval) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (unitInterval))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ S : Set (Set ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact45 branchAxiom1) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(FirstCountableTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) :=
  propLogic13 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS := TopologyByExample.onePoint_todorcevicStrongS_frechetUrysohn branchAxiom1
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace unitInterval :=
  propLogic4 (FirstCountableTopology unitInterval) (FrechetUrysohnSpace unitInterval) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (unitInterval))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)) :=
  propLogic2 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact50 branchAxiom1) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SequentialSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS) (SequentialSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SequentialSpace unitInterval :=
  propLogic4 (FrechetUrysohnSpace unitInterval) (SequentialSpace unitInterval) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (unitInterval))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SequentialSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)) :=
  propLogic2 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact53 branchAxiom1) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.todorcevicStrongS_hereditarilySeparable branchAxiom1
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace unitInterval :=
  propLogic3 (TopologyByExample.HereditarilySeparableSpace unitInterval) (SecondCountableTopology unitInterval) (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (unitInterval))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace unitInterval :=
  propLogic3 (TopologyByExample.CountablyTightSpace unitInterval) (TopologyByExample.HereditarilySeparableSpace unitInterval) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (unitInterval))) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)) :=
  propLogic2 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact58 branchAxiom1) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.RadialSpace unitInterval := by
  first
  | infer_instance
  |
    have h105 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (TopologyByExample.RadialSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace unitInterval)
    have h104 : TopologyByExample.RadialSpace unitInterval := propLogic4 (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (TopologyByExample.RadialSpace unitInterval) h105 (fact63 branchAxiom1)
    exact h104
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.RadialSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)) :=
  propLogic2 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact62 branchAxiom1) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.firstCountableTopology
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SeqCompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic68 _ _ («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SeqCompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h111 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CountablyCompactSpace unitInterval) → (SeqCompactSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1 h2
      let : CountablyCompactSpace unitInterval := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace unitInterval)
    have h110 : SeqCompactSpace unitInterval := propLogic17 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) h111 (fact63 branchAxiom1) (fact32 branchAxiom1)
    exact h110
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SeqCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)) :=
  propLogic2 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact67 branchAxiom1) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic4 (FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace) (FrechetUrysohnSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_fullyT4Space branchAxiom1
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic10 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic21 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (FrechetUrysohnSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact70 branchAxiom1) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicStrongSSpace :=
  propLogic45 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicStrongSSpace) (T1Space TopologyByExample.TodorcevicStrongSSpace) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace)) (h2 := h2)) (fact14 branchAxiom1) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic3 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)) :=
  propLogic96 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic3 (CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic70 _ _ _ _ («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact78 branchAxiom1) (fact3 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic25 (CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h134 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h133 : CompletelyNormalSpace unitInterval := propLogic3 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) h134 (fact63 branchAxiom1)
    exact h133
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat unitInterval) :=
  propLogic25 (CompletelyNormalSpace unitInterval) (TopologyByExample.ContainsBetaNat unitInterval) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (unitInterval))) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) :=
  propLogic28 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact80 branchAxiom1) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 (CompactSpace TopologyByExample.OnePointTodorcevicStrongS) (CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic30 (CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (PerfectlyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact84 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) :=
  propLogic13 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic71 (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact40 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ParacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic8 (TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) (ParacompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) :=
  propLogic13 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact89 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)) :=
  propLogic2 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact79 branchAxiom1) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)) :=
  propLogic2 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact57 branchAxiom1) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic44 (DiscreteTopology unitInterval) (TopologyByExample.LocallyArcConnectedSpace unitInterval) (TopologyByExample.ScatteredSpace unitInterval) (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval))) (fact18 branchAxiom1) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) :=
  propLogic11 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic4 (TopologyByExample.ArcConnectedSpace unitInterval) (TopologyByExample.PathPreconnectedSpace unitInterval) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval))) (fact95 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PreconnectedSpace unitInterval :=
  propLogic3 (PreconnectedSpace unitInterval) (TopologyByExample.PathPreconnectedSpace unitInterval) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (unitInterval))) (fact96 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Subsingleton unitInterval) :=
  propLogic8 (Finite unitInterval) (Subsingleton unitInterval) (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (unitInterval))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PreirreducibleSpace unitInterval) :=
  propLogic32 (PreirreducibleSpace unitInterval) (Subsingleton unitInterval) (T2Space unitInterval) (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (unitInterval))) (fact7 branchAxiom1) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(IndiscreteTopology unitInterval) :=
  propLogic8 (PreirreducibleSpace unitInterval) (IndiscreteTopology unitInterval) (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (unitInterval))) (fact99 branchAxiom1)
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic30 (PreconnectedSpace unitInterval) (IndiscreteTopology unitInterval) (ZeroDimensionalSpace unitInterval) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (unitInterval))) (fact97 branchAxiom1) (fact100 branchAxiom1)
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) :=
  propLogic11 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact101 branchAxiom1)
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ExtremallyDisconnected TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic32 (ExtremallyDisconnected TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact3 branchAxiom1) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ExtremallyDisconnected TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact103 branchAxiom1)
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ExtremallyDisconnected ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) :=
  propLogic13 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact104 branchAxiom1)
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic33 _ _ _ _ («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact3 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic34 (CompletelyRegularSpace TopologyByExample.OnePointTodorcevicStrongS) (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (ExtremallyDisconnected TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.FSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (h3 := h3)) (fact106 branchAxiom1) (fact45 branchAxiom1) (fact104 branchAxiom1)
@[nolint unusedArguments]
theorem fact108 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) :=
  propLogic13 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact107 branchAxiom1)
@[nolint unusedArguments]
theorem fact109 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) := by
  have h187 : (∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) := by
    clear * -
    let X : Type _ := TopologyByExample.OnePointTodorcevicStrongS
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)
  have h186 : ¬(∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) := propLogic57 (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) h187 (fact45 branchAxiom1) (fact37 branchAxiom1)
  exact h186
@[nolint unusedArguments]
theorem fact110 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(∃ o : LinearOrder ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)), @OrderTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)) _ o.toPreorder) :=
  propLogic80 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact109 branchAxiom1)
@[nolint unusedArguments]
theorem fact111 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.scatteredSpace
@[nolint unusedArguments]
theorem fact112 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact111 branchAxiom1)
@[nolint unusedArguments]
theorem fact113 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_countable
@[nolint unusedArguments]
theorem fact114 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic36 _ _ («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact113 branchAxiom1)
@[nolint unusedArguments]
theorem fact115 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.DyadicSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic37 (Countable TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.DyadicSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.ScatteredSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact112 branchAxiom1) (fact114 branchAxiom1)
@[nolint unusedArguments]
theorem fact116 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) :=
  propLogic13 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact115 branchAxiom1)
@[nolint unusedArguments]
theorem fact117 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic38 (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (h2 := h2)) (fact45 branchAxiom1) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact118 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) :=
  propLogic13 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact117 branchAxiom1)
@[nolint unusedArguments]
theorem fact119 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic32 (TopologyByExample.CorsonCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.SeparableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact41 branchAxiom1) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact120 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) :=
  propLogic13 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval))) (fact119 branchAxiom1)
@[nolint unusedArguments]
theorem fact121 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PreconnectedSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) :=
  have _h206 : Nonempty TopologyByExample.OnePointTodorcevicStrongS := inferInstance
  have _h207 : Nonempty unitInterval := inferInstance
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (Y := (unitInterval)))
end conditionalProof26
open conditionalProof26 in
theorem conditionalWitness26 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (CompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) ∧ (T2Space ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) ∧ (¬(Finite ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)))) ∧ (Cardinal.mk ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) ∧ (∀ S : Set (Set ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) ∧ (SequentialSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) ∧ (SeqCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)))) ∧ (CompletelyNormalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) ∧ (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)), @OrderTopology ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OnePointTodorcevicStrongS) ⊕ (unitInterval)))) :=
  ⟨(fact2 branchAxiom1), (fact8 branchAxiom1), (fact13 branchAxiom1), (fact24 branchAxiom1), (fact29 branchAxiom1), (fact36 branchAxiom1), (fact39 branchAxiom1), (fact43 branchAxiom1), (fact48 branchAxiom1), (fact49 branchAxiom1), (fact52 branchAxiom1), (fact55 branchAxiom1), (fact61 branchAxiom1), (fact65 branchAxiom1), (fact69 branchAxiom1), (fact76 branchAxiom1), (fact83 branchAxiom1), (fact86 branchAxiom1), (fact90 branchAxiom1), (fact91 branchAxiom1), (fact92 branchAxiom1), (fact94 branchAxiom1), (fact102 branchAxiom1), (fact105 branchAxiom1), (fact108 branchAxiom1), (fact110 branchAxiom1), (fact116 branchAxiom1), (fact118 branchAxiom1), (fact120 branchAxiom1), (fact121 branchAxiom1)⟩

namespace conditionalProof47
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := TopologyByExample.FedorchukDuplicate.compactSpace
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic5 (CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (CompactSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.t2Space
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := TopologyByExample.FedorchukDuplicate.t2Space
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic5 (T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact3 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.Fedorchuk.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic55 (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (SecondCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  have _h11 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic9 _ _ («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  propLogic10 (Finite ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (SecondCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) < Cardinal.continuum) :=
  propLogic8 (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) < Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h1 := h1)) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) < Cardinal.continuum) (Countable (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  have _h19 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h20 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic13 _ _ _ («conditional_rule.product-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) ≤ Cardinal.continuum) :=
  have _h23 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h24 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic13 _ _ _ («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) := TopologyByExample.FedorchukDuplicate.not_weightAtMostContinuum
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  have _h27 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h28 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic11 _ _ _ («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  have _h33 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h34 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic13 _ _ _ («conditional_rule.product-metrizable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FedorchukDuplicate.not_ccc
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic8 (∀ S : Set (Set (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  have _h39 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  propLogic9 _ _ («conditional_rule.product-separable-second-factor» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h42 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  propLogic9 _ _ («conditional_rule.product-countable-chain-condition-second-factor» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  have _h45 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic9 _ _ («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic75 (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (TopologyByExample.RadialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact3 branchAxiom1) (fact25 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  have _h53 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h54 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic58 _ _ _ («conditional_rule.product-radial-factors» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  propLogic10 (FrechetUrysohnSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (TopologyByExample.RadialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic73 (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (SequentialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact3 branchAxiom1) (fact29 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  have _h60 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h61 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic58 _ _ _ («conditional_rule.product-sequential-factors» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := TopologyByExample.FedorchukDuplicate.countablyTightSpace
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic127 _ _ _ _ _ _ _ («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact32 branchAxiom1) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk.Space branchAxiom1)) := TopologyByExample.Fedorchuk.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) := TopologyByExample.FedorchukDuplicate.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  have _h69 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h70 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic28 _ _ _ («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact35 branchAxiom1) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  propLogic76 (Finite ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (SeqCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (h2 := h2)) (fact10 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  propLogic95 (TopologyByExample.ContainsBetaNat ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (CountablyCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic30 (CountablyCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact40 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  have _h80 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic9 _ _ («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Fedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (TopologyByExample.Fedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.completelyNormalSpace
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 (CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (NormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic3 (T1Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic79 (∀ S : Set (Set (TopologyByExample.Fedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (NormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T1Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h2 := h2)) (fact43 branchAxiom1) (fact45 branchAxiom1) (fact46 branchAxiom1) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  have _h91 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h92 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic58 _ _ _ («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic10 (Finite (TopologyByExample.Fedorchuk.Space branchAxiom1)) (SecondCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) (CountablyCompactSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.FedorchukDuplicate.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic55 (Cardinal.mk (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) (T2Space (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact1 branchAxiom1) (fact4 branchAxiom1) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic30 (CountablyCompactSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact50 branchAxiom1) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  propLogic128 _ _ _ _ _ _ _ _ _ («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact0 branchAxiom1) (fact46 branchAxiom1) (fact49 branchAxiom1) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic10 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  have _h107 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h108 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic63 _ _ _ («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic37 (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (TopologyByExample.ScatteredSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact29 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  have _h113 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h114 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic13 _ _ _ («conditional_rule.product-scattered» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := TopologyByExample.FedorchukDuplicate.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) :=
  propLogic5 (ZeroDimensionalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (ZeroDimensionalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact59 branchAxiom1) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic25 (CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic50 (CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.FSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Finite (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h4 := h4)) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact49 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic10 (ExtremallyDisconnected (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.FSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  have _h125 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic9 _ _ («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  have _h128 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h129 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic58 _ _ _ («conditional_rule.product-f-space-factors» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.Fedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.Fedorchuk.Space branchAxiom1) _ o.toPreorder) := by
  have h133 : (∃ o : LinearOrder (TopologyByExample.Fedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.Fedorchuk.Space branchAxiom1) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) → (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fedorchuk.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1))
  have h132 : ¬(∃ o : LinearOrder (TopologyByExample.Fedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.Fedorchuk.Space branchAxiom1) _ o.toPreorder) := propLogic57 (TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.Fedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.Fedorchuk.Space branchAxiom1) _ o.toPreorder) h133 (fact32 branchAxiom1) (fact7 branchAxiom1)
  exact h132
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)), @OrderTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) _ o.toPreorder) :=
  have _h134 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h135 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic91 _ _ _ _ _ («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact0 branchAxiom1) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic38 (CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.DyadicSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact44 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  have _h140 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h141 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic13 _ _ _ («conditional_rule.product-dyadic» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic37 (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact29 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 (TopologyByExample.CorsonCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.EberleinCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  have _h148 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h149 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic13 _ _ _ («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  have _h152 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h153 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic13 _ _ _ («conditional_rule.product-corson-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) := TopologyByExample.Fedorchuk.not_preconnectedSpace
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) :=
  have _h156 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h157 : Nonempty (TopologyByExample.FedorchukDuplicate.Space branchAxiom1) := inferInstance
  propLogic13 _ _ _ («conditional_rule.product-connected» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) (fact75 branchAxiom1)
end conditionalProof47
open conditionalProof47 in
theorem conditionalWitness47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(Finite ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(Countable ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(Cardinal.mk ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(SequentialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)), @OrderTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) × (TopologyByExample.FedorchukDuplicate.Space branchAxiom1)))) :=
  ⟨(fact2 branchAxiom1), (fact5 branchAxiom1), (fact10 branchAxiom1), (fact13 branchAxiom1), (fact14 branchAxiom1), (fact16 branchAxiom1), (fact18 branchAxiom1), (fact21 branchAxiom1), (fact22 branchAxiom1), (fact23 branchAxiom1), (fact28 branchAxiom1), (fact31 branchAxiom1), (fact34 branchAxiom1), (fact27 branchAxiom1), (fact38 branchAxiom1), (fact37 branchAxiom1), (fact39 branchAxiom1), (fact42 branchAxiom1), (fact48 branchAxiom1), (fact54 branchAxiom1), (fact56 branchAxiom1), (fact58 branchAxiom1), (fact61 branchAxiom1), (fact65 branchAxiom1), (fact66 branchAxiom1), (fact68 branchAxiom1), (fact70 branchAxiom1), (fact73 branchAxiom1), (fact74 branchAxiom1), (fact76 branchAxiom1)⟩

namespace conditionalProof55
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.compactSpace
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic0 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := TopologyByExample.FedorchukPartialDuplicate.compactSpace
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic5 (CompactSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (CompactSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact2 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.t2Space
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.t2Space
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic0 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact5 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := TopologyByExample.FedorchukPartialDuplicate.t2Space
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic5 (T2Space (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (T2Space (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact7 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.ConnectedFedorchuk.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic55 (Cardinal.mk (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact1 branchAxiom1) (fact6 branchAxiom1) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic8 (FirstCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (SecondCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) :=
  propLogic29 _ _ _ («conditional_rule.sum-second-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  have _h17 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic9 _ _ («conditional_rule.product-second-countable-first-factor» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  propLogic10 (Finite (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (SecondCountableTopology (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FedorchukPartialDuplicate.not_ccc
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic8 (∀ S : Set (Set (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic10 (Countable (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  have h26 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := h26
  have _h25 : Nonempty ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := inferInstance
  have _h27 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic11 _ _ _ («conditional_rule.product-countable» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.FedorchukPartialDuplicate.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) ≤ Cardinal.continuum) :=
  have h31 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := h31
  have _h30 : Nonempty ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := inferInstance
  have _h32 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic11 _ _ _ («conditional_rule.product-cardinality-at-most-c» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic0 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact22 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := TopologyByExample.FedorchukPartialDuplicate.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic5 (TopologyByExample.WeightAtMostContinuum (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact24 branchAxiom1) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic55 (Cardinal.mk (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (T2Space (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact3 branchAxiom1) (fact8 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic8 (FirstCountableTopology (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  have h44 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := h44
  have _h43 : Nonempty ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := inferInstance
  have _h45 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic11 _ _ _ («conditional_rule.product-metrizable» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  have h49 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := h49
  have _h48 : Nonempty ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := inferInstance
  propLogic9 _ _ («conditional_rule.product-separable-second-factor» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have h53 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := h53
  have _h52 : Nonempty ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := inferInstance
  propLogic9 _ _ («conditional_rule.product-countable-chain-condition-second-factor» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) :=
  propLogic29 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  have _h58 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic9 _ _ («conditional_rule.product-first-countable-first-factor» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := TopologyByExample.FedorchukPartialDuplicate.countablyTightSpace
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic73 (Cardinal.mk (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) ≤ Cardinal.continuum) (SequentialSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (T2Space (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact8 branchAxiom1) (fact25 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic10 (FrechetUrysohnSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (SequentialSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic57 (TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (TopologyByExample.RadialSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact34 branchAxiom1) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  have h69 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := h69
  have _h68 : Nonempty ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := inferInstance
  have _h70 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic63 _ _ _ («conditional_rule.product-radial-factors» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  propLogic10 (FrechetUrysohnSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (TopologyByExample.RadialSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  have h75 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := h75
  have _h74 : Nonempty ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := inferInstance
  have _h76 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic63 _ _ _ («conditional_rule.product-sequential-factors» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic0 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact42 branchAxiom1) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic59 _ _ _ _ _ _ _ («conditional_rule.product-countable-tightness-compact-t2» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact3 branchAxiom1) (fact8 branchAxiom1) (fact45 branchAxiom1) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk.Space branchAxiom1)) := TopologyByExample.Fedorchuk.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := TopologyByExample.ConnectedFedorchuk.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) :=
  propLogic26 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact47 branchAxiom1) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) := TopologyByExample.FedorchukPartialDuplicate.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  have h91 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := h91
  have _h90 : Nonempty ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := inferInstance
  have _h92 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic28 _ _ _ («conditional_rule.product-has-nontrivial-convergent-sequence» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact49 branchAxiom1) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  propLogic76 (Finite (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (SeqCompactSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (h2 := h2)) (fact15 branchAxiom1) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  propLogic95 (TopologyByExample.ContainsBetaNat (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (TopologyByExample.CountablyTightSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (CountablyCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic30 (CountablyCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact54 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) :=
  propLogic29 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  have _h104 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic9 _ _ («conditional_rule.product-perfectly-normal-first-factor» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic61 (CompactSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (T2Space (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact3 branchAxiom1) (fact8 branchAxiom1) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  have h110 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := h110
  have _h109 : Nonempty ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := inferInstance
  have _h111 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic63 _ _ _ («conditional_rule.product-hereditarily-paracompact-factors» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) :=
  propLogic3 (T1Space (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (T2Space (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic8 (∀ S : Set (Set (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic37 (TopologyByExample.DyadicSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (Finite (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (T2Space (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact8 branchAxiom1) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  propLogic62 _ _ _ _ _ _ _ _ _ («conditional_rule.product-completely-normal-compact-t1-infinite» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact3 branchAxiom1) (fact60 branchAxiom1) (fact62 branchAxiom1) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic10 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  have h125 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := h125
  have _h124 : Nonempty ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := inferInstance
  have _h126 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic63 _ _ _ («conditional_rule.product-hereditarily-separable-factors» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic37 (Cardinal.mk (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) ≤ Cardinal.continuum) (TopologyByExample.ScatteredSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact25 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  have h132 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := h132
  have _h131 : Nonempty ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := inferInstance
  have _h133 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic11 _ _ _ («conditional_rule.product-scattered» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := TopologyByExample.ConnectedFedorchuk.not_zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) :=
  propLogic29 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  have h139 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := h139
  have _h138 : Nonempty ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := inferInstance
  have _h140 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic13 _ _ _ («conditional_rule.product-zero-dimensional» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.preconnectedSpace
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic10 (DiscreteTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (DiscreteTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact71 branchAxiom1) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic8 (TotallyDisconnectedSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic31 (ExtremallyDisconnected (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact6 branchAxiom1) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) :=
  propLogic29 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  have _h153 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic9 _ _ («conditional_rule.product-extremally-disconnected-first-factor» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := TopologyByExample.FedorchukPartialDuplicate.completelyNormalSpace
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic25 (CompletelyNormalSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic50 (CompactSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (TopologyByExample.FSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (Finite (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (T2Space (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (h4 := h4)) (fact3 branchAxiom1) (fact8 branchAxiom1) (fact62 branchAxiom1) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  have h161 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := h161
  have _h160 : Nonempty ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := inferInstance
  have _h162 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic63 _ _ _ («conditional_rule.product-f-space-factors» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1), @OrderTopology (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) _ o.toPreorder) := by
  have h166 : (∃ o : LinearOrder (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1), @OrderTopology (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) → (FirstCountableTopology (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))
  have h165 : ¬(∃ o : LinearOrder (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1), @OrderTopology (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) _ o.toPreorder) := propLogic57 (TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1), @OrderTopology (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) _ o.toPreorder) h166 (fact34 branchAxiom1) (fact27 branchAxiom1)
  exact h165
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)), @OrderTopology (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) _ o.toPreorder) :=
  have h168 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := h168
  have _h167 : Nonempty ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := inferInstance
  have _h169 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic67 _ _ _ _ _ («conditional_rule.product-linearly-orderable-compact-factors» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact3 branchAxiom1) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  have h173 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := h173
  have _h172 : Nonempty ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := inferInstance
  have _h174 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic11 _ _ _ («conditional_rule.product-dyadic» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic37 (Cardinal.mk (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact25 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) :=
  propLogic8 (TopologyByExample.CorsonCompactSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (TopologyByExample.EberleinCompactSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  have h182 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := h182
  have _h181 : Nonempty ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := inferInstance
  have _h183 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic11 _ _ _ («conditional_rule.product-eberlein-compact» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  have h187 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := h187
  have _h186 : Nonempty ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := inferInstance
  have _h188 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic11 _ _ _ («conditional_rule.product-corson-compact» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) := TopologyByExample.FedorchukPartialDuplicate.not_preconnectedSpace
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) :=
  have h192 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := h192
  have _h191 : Nonempty ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := inferInstance
  have _h193 : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1) := inferInstance
  propLogic11 _ _ _ («conditional_rule.product-connected» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (Y := (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) (fact89 branchAxiom1)
end conditionalProof55
open conditionalProof55 in
theorem conditionalWitness55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) ∧ (T2Space (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) ∧ (¬(Finite (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(Countable (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(Cardinal.mk (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.SeparableSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(∀ S : Set (Set (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(SequentialSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (TopologyByExample.CountablyTightSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1))) ∧ (¬(TopologyByExample.RadialSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(SeqCompactSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(PerfectlyNormalSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(CompletelyNormalSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(ExtremallyDisconnected (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(TopologyByExample.FSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)), @OrderTopology (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) × (TopologyByExample.FedorchukPartialDuplicate.Space branchAxiom1)))) :=
  ⟨(fact4 branchAxiom1), (fact9 branchAxiom1), (fact15 branchAxiom1), (fact19 branchAxiom1), (fact21 branchAxiom1), (fact26 branchAxiom1), (fact29 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1), (fact33 branchAxiom1), (fact39 branchAxiom1), (fact40 branchAxiom1), (fact46 branchAxiom1), (fact38 branchAxiom1), (fact52 branchAxiom1), (fact51 branchAxiom1), (fact53 branchAxiom1), (fact57 branchAxiom1), (fact59 branchAxiom1), (fact63 branchAxiom1), (fact65 branchAxiom1), (fact67 branchAxiom1), (fact70 branchAxiom1), (fact77 branchAxiom1), (fact81 branchAxiom1), (fact83 branchAxiom1), (fact84 branchAxiom1), (fact87 branchAxiom1), (fact88 branchAxiom1), (fact90 branchAxiom1)⟩

namespace conditionalProof63
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.eberleinCompactSpace
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic3 (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic3 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact0 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.t2Space
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact5 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffDuplicateCantor.not_countableChainCondition
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic8 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic10 (SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic10 (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) (SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  propLogic10 (Countable ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) (TopologicalSpace.SeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.Fedorchuk.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) ≤ Cardinal.continuum) :=
  propLogic12 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.firstCountableTopology
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum :=
  propLogic15 (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact3 branchAxiom1) (fact6 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic19 (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h3 := h3)) (fact3 branchAxiom1) (fact6 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact17 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic8 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic30 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact3 branchAxiom1) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic29 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic55 (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact0 branchAxiom1) (fact5 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  propLogic12 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic73 (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (SequentialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact5 branchAxiom1) (fact17 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic10 (FrechetUrysohnSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (SequentialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  propLogic12 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  propLogic12 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic4 (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact33 branchAxiom1) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic75 (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (TopologyByExample.RadialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact5 branchAxiom1) (fact38 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  propLogic12 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (SecondCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic10 (Finite (TopologyByExample.Fedorchuk.Space branchAxiom1)) (SecondCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk.Space branchAxiom1)) := TopologyByExample.Fedorchuk.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic76 (Finite (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk.Space branchAxiom1)) (SeqCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h2 := h2)) (fact42 branchAxiom1) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  propLogic12 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic124 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact46 branchAxiom1) (fact3 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic23 (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h2 := h2)) (fact47 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) :=
  propLogic84 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.completelyNormalSpace
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic25 (CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.hereditarilyParacompactSpace
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic5 (CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact52 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic25 (CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  propLogic26 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact51 branchAxiom1) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic4 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic3 (LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic8 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic44 (HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact57 branchAxiom1) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Fedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (TopologyByExample.Fedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 (CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (NormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic3 (T1Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (CountablyCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic30 (CountablyCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact64 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic79 (∀ S : Set (Set (TopologyByExample.Fedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (NormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T1Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h2 := h2)) (fact61 branchAxiom1) (fact62 branchAxiom1) (fact63 branchAxiom1) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  propLogic12 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact50 branchAxiom1) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic10 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic10 (Countable TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic49 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (Countable TopologyByExample.AlexandroffDuplicateCantor.Space) (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact3 branchAxiom1) (fact6 branchAxiom1) (fact18 branchAxiom1) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact74 branchAxiom1) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic21 (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact47 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic32 (ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact6 branchAxiom1) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic66 (CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact80 branchAxiom1) (fact6 branchAxiom1) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder) := TopologyByExample.AlexandroffDuplicateCantor.not_linearlyOrderable
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), @OrderTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) _ o.toPreorder) :=
  propLogic42 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic37 (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact17 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 (TopologyByExample.CorsonCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.EberleinCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  propLogic12 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  propLogic12 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space))) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) :=
  have _h154 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h155 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
end conditionalProof63
open conditionalProof63 in
theorem conditionalWitness63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(Finite ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Countable ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), @OrderTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) :=
  ⟨(fact4 branchAxiom1), (fact7 branchAxiom1), (fact12 branchAxiom1), (fact14 branchAxiom1), (fact16 branchAxiom1), (fact21 branchAxiom1), (fact24 branchAxiom1), (fact13 branchAxiom1), (fact25 branchAxiom1), (fact27 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1), (fact37 branchAxiom1), (fact40 branchAxiom1), (fact45 branchAxiom1), (fact49 branchAxiom1), (fact55 branchAxiom1), (fact60 branchAxiom1), (fact67 branchAxiom1), (fact68 branchAxiom1), (fact70 branchAxiom1), (fact73 branchAxiom1), (fact76 branchAxiom1), (fact79 branchAxiom1), (fact82 branchAxiom1), (fact84 branchAxiom1), (fact85 branchAxiom1), (fact88 branchAxiom1), (fact89 branchAxiom1), (fact90 branchAxiom1)⟩

theorem conditional82_contextAxiom0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1 := by
  classical
  have h2 : (TopologyByExample.OrdinalCombinatorics.Diamond) → (Cardinal.continuum.{0} = Cardinal.aleph 1) := TopologyByExample.OrdinalCombinatorics.Diamond.continuum_hypothesis
  have h1 : Cardinal.continuum.{0} = Cardinal.aleph 1 := by tauto
  have h4 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) := TopologyByExample.TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch
  have h3 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1 := by tauto
  exact h3
assert_standard_axioms conditional82_contextAxiom0
theorem conditional82_contextAxiom1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.continuum.{0} = Cardinal.aleph 1 := by
  classical
  have h2 : (TopologyByExample.OrdinalCombinatorics.Diamond) → (Cardinal.continuum.{0} = Cardinal.aleph 1) := TopologyByExample.OrdinalCombinatorics.Diamond.continuum_hypothesis
  have h1 : Cardinal.continuum.{0} = Cardinal.aleph 1 := by tauto
  exact h1
assert_standard_axioms conditional82_contextAxiom1
namespace conditionalProof82
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) := TopologyByExample.KunenChCorson.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic1 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic2 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) := TopologyByExample.KunenChCorson.t2Space
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.t2Space (conditional82_contextAxiom0 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace := by let := TopologyByExample.TodorcevicStrongSSpace.locallyCompactSpace (conditional82_contextAxiom0 branchAxiom1); infer_instance
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic7 _ _ _ («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact4 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic2 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact3 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) := TopologyByExample.KunenChCorson.not_separableSpace
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) :=
  propLogic10 (SecondCountableTopology (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (TopologicalSpace.SeparableSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) :=
  propLogic10 (Finite (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (SecondCountableTopology (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic13 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic13 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic10 (Countable ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) (TopologicalSpace.SeparableSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) :=
  propLogic4 (CompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (CountablyCompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) := TopologyByExample.KunenChCorson.perfectlyNormalSpace
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) :=
  propLogic14 (CountablyCompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (FirstCountableTopology (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (PerfectlyNormalSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact14 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ≤ Cardinal.continuum :=
  propLogic15 (Cardinal.mk (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (FirstCountableTopology (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (T2Space (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.TodorcevicStrongSSpace ≤ Cardinal.continuum := TopologyByExample.todorcevicStrongS_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.OnePointTodorcevicStrongS ≤ Cardinal.continuum :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) ≤ Cardinal.continuum :=
  propLogic2 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact17 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) :=
  propLogic19 (Cardinal.mk (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (T2Space (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (h3 := h3)) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.todorcevicStrongS_weightAtMostContinuum (conditional82_contextAxiom0 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic20 _ _ _ _ («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact5 branchAxiom1) (fact4 branchAxiom1) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic2 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact21 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) :=
  propLogic30 (CountablyCompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (SecondCountableTopology (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact14 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) :=
  propLogic10 (TopologicalSpace.MetrizableSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic13 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SigmaCompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) :=
  propLogic4 (CompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (SigmaCompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LindelofSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) :=
  propLogic3 (LindelofSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (SigmaCompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : HereditarilyLindelofSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) :=
  propLogic5 (HereditarilyLindelofSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (LindelofSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (PerfectlyNormalSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact29 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.separableSpace (conditional82_contextAxiom0 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact31 branchAxiom1) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic3 (T1Space TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_lindelofSpace
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic22 _ _ _ («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact36 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic11 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CorsonCompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) := TopologyByExample.KunenChCorson.corsonCompactSpace
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) :=
  propLogic4 (TopologyByExample.CorsonCompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (FrechetUrysohnSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS := TopologyByExample.onePoint_todorcevicStrongS_frechetUrysohn (conditional82_contextAxiom0 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic2 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact41 branchAxiom1) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) :=
  propLogic4 (FrechetUrysohnSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (SequentialSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS) (SequentialSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic2 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact44 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (SequentialSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.todorcevicStrongS_hereditarilySeparable (conditional82_contextAxiom0 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic2 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact47 branchAxiom1) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.RadialSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) :=
  propLogic4 (FrechetUrysohnSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (TopologyByExample.RadialSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.RadialSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic2 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact52 branchAxiom1) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) :=
  propLogic17 (CountablyCompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (SequentialSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (SeqCompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact44 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.firstCountableTopology
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic68 _ _ («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic2 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact55 branchAxiom1) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) :=
  propLogic23 (Finite (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (SeqCompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (h2 := h2)) (fact55 branchAxiom1) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic96 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) :=
  propLogic3 (CompletelyNormalSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (PerfectlyNormalSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) :=
  propLogic25 (CompletelyNormalSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (TopologyByExample.ContainsBetaNat (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace (conditional82_contextAxiom0 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic3 (CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic70 _ _ _ _ («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact64 branchAxiom1) (fact4 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic25 (CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic28 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact62 branchAxiom1) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 (CompactSpace TopologyByExample.OnePointTodorcevicStrongS) (CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic30 (CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (PerfectlyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact68 branchAxiom1) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic11 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic71 (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact32 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic8 (TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) (ParacompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic11 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic2 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact61 branchAxiom1) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) :=
  propLogic10 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (TopologicalSpace.SeparableSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic13 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) :=
  propLogic10 (Countable (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (TopologicalSpace.SeparableSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) :=
  propLogic49 (CompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Countable (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (FirstCountableTopology (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (TopologyByExample.ScatteredSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (T2Space (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact16 branchAxiom1) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic13 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) := TopologyByExample.KunenChCorson.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.zeroDimensionalSpace (conditional82_contextAxiom0 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic89 _ _ _ («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact82 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic2 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact81 branchAxiom1) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) :=
  propLogic50 (CompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (TopologyByExample.ContainsBetaNat (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (TopologyByExample.FSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Finite (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (T2Space (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (h4 := h4)) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact10 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) :=
  propLogic10 (ExtremallyDisconnected (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (TopologyByExample.FSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic13 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic13 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)), @OrderTopology (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) _ o.toPreorder) := by
  have h147 : (TopologyByExample.CorsonCompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) → (∃ o : LinearOrder (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)), @OrderTopology (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) _ o.toPreorder) → (TopologicalSpace.MetrizableSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))
  have h146 : ¬(∃ o : LinearOrder (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)), @OrderTopology (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) _ o.toPreorder) := propLogic92 (TopologyByExample.CorsonCompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (∃ o : LinearOrder (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)), @OrderTopology (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) _ o.toPreorder) (TopologicalSpace.MetrizableSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) h147 (fact40 branchAxiom1) (fact26 branchAxiom1)
  exact h146
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)), @OrderTopology ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) _ o.toPreorder) :=
  propLogic80 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact89 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) :=
  propLogic38 (CompletelyNormalSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (TopologyByExample.DyadicSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (TopologicalSpace.MetrizableSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)))) (fact61 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic13 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact91 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) :=
  propLogic38 (∀ S : Set (Set (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (TopologicalSpace.MetrizableSpace (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (h2 := h2)) (fact31 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic13 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic8 (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic32 (TopologyByExample.CorsonCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.SeparableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact95 branchAxiom1) (fact96 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic11 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact97 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  have _h166 : Nonempty (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) := TopologyByExample.KunenChCorson.nonempty
  have _h167 : Nonempty TopologyByExample.OnePointTodorcevicStrongS := inferInstance
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS)))
end conditionalProof82
open conditionalProof82 in
theorem conditionalWitness82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (T2Space ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (¬(Finite ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(Countable ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (Cardinal.mk ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (∀ S : Set (Set ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (SequentialSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (SeqCompactSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (CompletelyNormalSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)), @OrderTopology ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.KunenChCorson.Space (conditional82_contextAxiom1 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) :=
  ⟨(fact2 branchAxiom1), (fact7 branchAxiom1), (fact11 branchAxiom1), (fact13 branchAxiom1), (fact20 branchAxiom1), (fact24 branchAxiom1), (fact27 branchAxiom1), (fact12 branchAxiom1), (fact35 branchAxiom1), (fact39 branchAxiom1), (fact43 branchAxiom1), (fact46 branchAxiom1), (fact51 branchAxiom1), (fact54 branchAxiom1), (fact58 branchAxiom1), (fact60 branchAxiom1), (fact67 branchAxiom1), (fact70 branchAxiom1), (fact74 branchAxiom1), (fact75 branchAxiom1), (fact77 branchAxiom1), (fact80 branchAxiom1), (fact84 branchAxiom1), (fact87 branchAxiom1), (fact88 branchAxiom1), (fact90 branchAxiom1), (fact92 branchAxiom1), (fact94 branchAxiom1), (fact98 branchAxiom1), (fact99 branchAxiom1)⟩

namespace conditionalProof92
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.compactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.t2Space_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact3 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic37 (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) (Finite TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space))) (fact4 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic3 (T1Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.FranklinCompact.Space :=
  propLogic3 (T1Space TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinCompact.Space))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-t1» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact9 branchAxiom1) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.completelyNormalSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 (CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (NormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace TopologyByExample.FranklinCompact.Space :=
  propLogic14 (CompactSpace TopologyByExample.FranklinCompact.Space) (NormalSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.FranklinCompact.Space))) (fact1 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact13 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic8 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic123 (Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (NormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (T1Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) (fact11 branchAxiom1) (fact15 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ≤ Cardinal.continuum := TopologyByExample.Ostaszewski.cardinalityAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum :=
  propLogic0 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact20 branchAxiom1) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.weightAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space :=
  propLogic19 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (h3 := h3)) (fact1 branchAxiom1) (fact4 branchAxiom1) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact23 branchAxiom1) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic30 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space))) (fact1 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.hereditarilySeparableSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.separableSpace
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact29 branchAxiom1) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space))) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact32 branchAxiom1) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic10 (FirstCountableTopology TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := TopologyByExample.Ostaszewski.not_sequentialSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic12 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) (SequentialSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact41 branchAxiom1) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic57 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space))) (fact43 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.seqCompactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic6 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space))) (fact1 branchAxiom1) (fact4 branchAxiom1) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact47 branchAxiom1) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space :=
  propLogic23 (Finite TopologyByExample.FranklinCompact.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2)) (fact49 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic84 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic25 (CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) :=
  propLogic25 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space))) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic26 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact53 branchAxiom1) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic37 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space))) (fact4 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.scatteredSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact61 branchAxiom1) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic65 (ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact63 branchAxiom1) (fact3 branchAxiom1) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic4 (CompactSpace TopologyByExample.FranklinCompact.Space) (ParacompactSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.FranklinCompact.Space))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space :=
  propLogic65 (ParacompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space))) (fact65 branchAxiom1) (fact4 branchAxiom1) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact64 branchAxiom1) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic50 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) (TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space) (Finite TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)) (h4 := h4)) (fact1 branchAxiom1) (fact4 branchAxiom1) (fact7 branchAxiom1) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected TopologyByExample.FranklinCompact.Space) :=
  propLogic10 (ExtremallyDisconnected TopologyByExample.FranklinCompact.Space) (TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.FranklinCompact.Space))) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) := by
  have h109 : (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinCompact.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)
  have h108 : ¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) := propLogic8 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) h109 (fact16 branchAxiom1)
  exact h108
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder) :=
  propLogic42 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic38 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2)) (fact33 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic10 (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  have _h122 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  have _h123 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space)))
end conditionalProof92
open conditionalProof92 in
theorem conditionalWitness92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(Finite ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)))) :=
  ⟨(fact2 branchAxiom1), (fact5 branchAxiom1), (fact8 branchAxiom1), (fact19 branchAxiom1), (fact22 branchAxiom1), (fact25 branchAxiom1), (fact27 branchAxiom1), (fact31 branchAxiom1), (fact34 branchAxiom1), (fact37 branchAxiom1), (fact38 branchAxiom1), (fact40 branchAxiom1), (fact44 branchAxiom1), (fact46 branchAxiom1), (fact50 branchAxiom1), (fact52 branchAxiom1), (fact55 branchAxiom1), (fact18 branchAxiom1), (fact57 branchAxiom1), (fact58 branchAxiom1), (fact60 branchAxiom1), (fact62 branchAxiom1), (fact67 branchAxiom1), (fact70 branchAxiom1), (fact71 branchAxiom1), (fact73 branchAxiom1), (fact74 branchAxiom1), (fact76 branchAxiom1), (fact78 branchAxiom1), (fact79 branchAxiom1)⟩

namespace conditionalProof93
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.compactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.t2Space_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact3 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic8 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) (SecondCountableTopology TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic10 (Finite TopologyByExample.Helly.Space) (SecondCountableTopology TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic3 (T1Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.Helly.Space :=
  propLogic3 (T1Space TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-t1» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact10 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic10 (Countable TopologyByExample.Helly.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic44 (Countable TopologyByExample.Helly.Space) (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (DiscreteTopology TopologyByExample.Helly.Space) (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1)) (fact16 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Helly.Space) :=
  propLogic21 (DiscreteTopology TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Helly.Space))) (fact14 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic31 (Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) (T1Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) (fact12 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ≤ Cardinal.continuum := TopologyByExample.Ostaszewski.cardinalityAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1)) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum :=
  propLogic0 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact22 branchAxiom1) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.weightAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogic19 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h3 := h3)) (fact1 branchAxiom1) (fact4 branchAxiom1) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact26 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic8 (CompletelyNormalSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic10 (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space))) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.hereditarilySeparableSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact34 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact36 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := TopologyByExample.Ostaszewski.not_sequentialSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic12 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic12 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic12 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic4 (FirstCountableTopology TopologyByExample.Helly.Space) (FrechetUrysohnSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space))) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.Helly.Space))) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact44 branchAxiom1) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic57 (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact44 branchAxiom1) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic12 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.seqCompactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 (CompactSpace TopologyByExample.Helly.Space) (CountablyCompactSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic17 (CountablyCompactSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (SeqCompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space))) (fact47 branchAxiom1) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact52 branchAxiom1) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) :=
  propLogic44 (DiscreteTopology TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.Helly.Space))) (fact47 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space :=
  propLogic45 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) (T1Space TopologyByExample.Helly.Space) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.Helly.Space)) (h2 := h2)) (fact11 branchAxiom1) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic84 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.completelyNormalSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic25 (CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogic25 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic26 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact60 branchAxiom1) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic37 (CompletelyNormalSpace TopologyByExample.Helly.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space))) (fact4 branchAxiom1) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) :=
  propLogic49 (CompactSpace TopologyByExample.Helly.Space) (Countable TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space))) (fact1 branchAxiom1) (fact4 branchAxiom1) (fact45 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 (LocallyConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic30 (LocallyConnectedSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (ZeroDimensionalSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space))) (fact70 branchAxiom1) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 (TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 (PreconnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 (CompactSpace TopologyByExample.Helly.Space) (WeaklyLocallyCompactSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace TopologyByExample.Helly.Space :=
  propLogic5 (RegularSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (WeaklyLocallyCompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space))) (fact4 branchAxiom1) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic10 (IndiscreteTopology TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.Helly.Space))) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreirreducibleSpace TopologyByExample.Helly.Space) :=
  propLogic32 (PreirreducibleSpace TopologyByExample.Helly.Space) (IndiscreteTopology TopologyByExample.Helly.Space) (RegularSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Helly.Space))) (fact77 branchAxiom1) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected TopologyByExample.Helly.Space) :=
  propLogic38 (PreconnectedSpace TopologyByExample.Helly.Space) (ExtremallyDisconnected TopologyByExample.Helly.Space) (PreirreducibleSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.Helly.Space))) (fact75 branchAxiom1) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace TopologyByExample.Helly.Space) :=
  propLogic50 (CompactSpace TopologyByExample.Helly.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (TopologyByExample.FSpace TopologyByExample.Helly.Space) (Finite TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (h4 := h4)) (fact1 branchAxiom1) (fact4 branchAxiom1) (fact8 branchAxiom1) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := by
  have h137 : (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.Helly.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.Helly.Space)
  have h136 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := propLogic8 (CompletelyNormalSpace TopologyByExample.Helly.Space) (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) h137 (fact29 branchAxiom1)
  exact h136
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder) :=
  propLogic42 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) :=
  propLogic31 (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.Helly.Space))) (fact45 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) :=
  propLogic38 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.Helly.Space)) (h2 := h2)) (fact16 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) :=
  propLogic32 (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.Helly.Space))) (fact15 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) :=
  have _h152 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  have _h153 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.Helly.Space)))
end conditionalProof93
open conditionalProof93 in
theorem conditionalWitness93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(Finite ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.Helly.Space)))) :=
  ⟨(fact2 branchAxiom1), (fact5 branchAxiom1), (fact9 branchAxiom1), (fact21 branchAxiom1), (fact25 branchAxiom1), (fact28 branchAxiom1), (fact32 branchAxiom1), (fact35 branchAxiom1), (fact37 branchAxiom1), (fact41 branchAxiom1), (fact42 branchAxiom1), (fact43 branchAxiom1), (fact49 branchAxiom1), (fact51 branchAxiom1), (fact55 branchAxiom1), (fact58 branchAxiom1), (fact62 branchAxiom1), (fact63 branchAxiom1), (fact65 branchAxiom1), (fact66 branchAxiom1), (fact67 branchAxiom1), (fact69 branchAxiom1), (fact72 branchAxiom1), (fact81 branchAxiom1), (fact83 branchAxiom1), (fact85 branchAxiom1), (fact87 branchAxiom1), (fact89 branchAxiom1), (fact91 branchAxiom1), (fact92 branchAxiom1)⟩

theorem conditional113_contextAxiom0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SuslinLine.ExistsBinarySouslinTree := by
  classical
  have h2 : (TopologyByExample.OrdinalCombinatorics.Diamond) → (TopologyByExample.SuslinLine.ExistsBinarySouslinTree) := TopologyByExample.SetTheory.existsBinarySouslinTree_of_diamond
  have h1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree := by tauto
  exact h1
assert_standard_axioms conditional113_contextAxiom0
theorem conditional113_contextAxiom1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1 := by
  classical
  have h2 : (TopologyByExample.OrdinalCombinatorics.Diamond) → (Cardinal.continuum.{0} = Cardinal.aleph 1) := TopologyByExample.OrdinalCombinatorics.Diamond.continuum_hypothesis
  have h1 : Cardinal.continuum.{0} = Cardinal.aleph 1 := by tauto
  have h4 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) := TopologyByExample.TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch
  have h3 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1 := by tauto
  exact h3
assert_standard_axioms conditional113_contextAxiom1
namespace conditionalProof113
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) := TopologyByExample.SuslinParovicenkoZeroDim.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic1 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) := TopologyByExample.SuslinParovicenkoZeroDim.t2Space
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.t2Space (conditional113_contextAxiom1 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace := by let := TopologyByExample.TodorcevicStrongSSpace.locallyCompactSpace (conditional113_contextAxiom1 branchAxiom1); infer_instance
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic7 _ _ _ («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact4 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact3 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_lindelofSpace
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic8 (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) (SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic10 (Finite TopologyByExample.OnePointTodorcevicStrongS) (SecondCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic29 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) :=
  propLogic3 (T1Space (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (T2Space (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic3 (T1Space TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-t1» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact13 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) :=
  propLogic14 (CompactSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (NormalSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (T2Space (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)))) (fact0 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic33 _ _ _ _ («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact4 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-normal» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact17 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 (CompactSpace TopologyByExample.OnePointTodorcevicStrongS) (CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic22 _ _ _ («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact14 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic30 (CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (PerfectlyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact20 branchAxiom1) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic29 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic123 (Countable ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) (NormalSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) (PerfectlyNormalSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) (T1Space ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) (fact16 branchAxiom1) (fact19 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) := TopologyByExample.SuslinParovicenkoZeroDim.hereditarilyParacompactSpace
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) :=
  propLogic83 (CompactSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (FrechetUrysohnSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (T2Space (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)))) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) := TopologyByExample.SuslinParovicenkoZeroDim.separableSpace
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ≤ Cardinal.continuum :=
  propLogic114 (Cardinal.mk (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (∀ S : Set (Set (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (T2Space (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (h4 := h4)) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact26 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.TodorcevicStrongSSpace ≤ Cardinal.continuum := TopologyByExample.todorcevicStrongS_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.OnePointTodorcevicStrongS ≤ Cardinal.continuum :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) ≤ Cardinal.continuum :=
  propLogic0 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact29 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) := TopologyByExample.SuslinParovicenkoZeroDim.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) :=
  propLogic3 (CompletelyRegularSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (ZeroDimensionalSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) :=
  propLogic4 (CompletelyRegularSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (RegularSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) :=
  propLogic17 (RegularSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)))) (fact27 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.todorcevicStrongS_weightAtMostContinuum (conditional113_contextAxiom1 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic20 _ _ _ _ («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact5 branchAxiom1) (fact4 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact36 branchAxiom1) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic8 (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic29 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.separableSpace (conditional113_contextAxiom1 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact27 branchAxiom1) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact28 branchAxiom1) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic29 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS := TopologyByExample.onePoint_todorcevicStrongS_frechetUrysohn (conditional113_contextAxiom1 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact26 branchAxiom1) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) :=
  propLogic4 (FrechetUrysohnSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (SequentialSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS) (SequentialSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact51 branchAxiom1) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (SequentialSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.todorcevicStrongS_hereditarilySeparable (conditional113_contextAxiom1 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact54 branchAxiom1) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.RadialSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) :=
  propLogic4 (FrechetUrysohnSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (TopologyByExample.RadialSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.RadialSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact59 branchAxiom1) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (CountablyCompactSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) :=
  propLogic17 (CountablyCompactSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (SequentialSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (SeqCompactSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)))) (fact51 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.firstCountableTopology
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic68 _ _ («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact63 branchAxiom1) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic4 (FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace) (FrechetUrysohnSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_fullyT4Space (conditional113_contextAxiom1 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic10 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic21 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (FrechetUrysohnSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact67 branchAxiom1) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicStrongSSpace :=
  propLogic45 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicStrongSSpace) (T1Space TopologyByExample.TodorcevicStrongSSpace) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace)) (h2 := h2)) (fact14 branchAxiom1) (fact70 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic3 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic84 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) := TopologyByExample.SuslinParovicenkoZeroDim.perfectlyNormalSpace
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) :=
  propLogic3 (CompletelyNormalSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (PerfectlyNormalSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) :=
  propLogic25 (CompletelyNormalSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace (conditional113_contextAxiom1 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic3 (CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic70 _ _ _ _ («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact78 branchAxiom1) (fact4 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic25 (CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic26 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact76 branchAxiom1) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic71 (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact42 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic8 (TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) (ParacompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic29 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact75 branchAxiom1) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) := TopologyByExample.SuslinParovicenkoZeroDim.not_hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic12 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) := TopologyByExample.SuslinParovicenkoZeroDim.not_scatteredSpace
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic12 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact89 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.zeroDimensionalSpace (conditional113_contextAxiom1 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic89 _ _ _ («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact91 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact33 branchAxiom1) (fact92 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic32 (ExtremallyDisconnected TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact4 branchAxiom1) (fact70 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact94 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic29 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact95 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic33 _ _ _ _ («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact4 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic34 (CompletelyRegularSpace TopologyByExample.OnePointTodorcevicStrongS) (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (ExtremallyDisconnected TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.FSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (h3 := h3)) (fact97 branchAxiom1) (fact46 branchAxiom1) (fact95 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic29 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) := by
  have h163 : (∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) := by
    clear * -
    let X : Type _ := TopologyByExample.OnePointTodorcevicStrongS
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)
  have h162 : ¬(∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) := propLogic57 (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) h163 (fact46 branchAxiom1) (fact21 branchAxiom1)
  exact h162
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)), @OrderTopology ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) _ o.toPreorder) :=
  propLogic42 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact100 branchAxiom1)
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.scatteredSpace
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact102 branchAxiom1)
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_countable
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic36 _ _ («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact104 branchAxiom1)
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic37 (Countable TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.DyadicSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.ScatteredSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact103 branchAxiom1) (fact105 branchAxiom1)
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic29 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact106 branchAxiom1)
@[nolint unusedArguments]
theorem fact108 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic38 (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.OnePointTodorcevicStrongS)) (h2 := h2)) (fact46 branchAxiom1) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact109 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic29 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact108 branchAxiom1)
@[nolint unusedArguments]
theorem fact110 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic32 (TopologyByExample.CorsonCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.MetrizableSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologicalSpace.SeparableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact43 branchAxiom1) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact111 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic29 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact110 branchAxiom1)
@[nolint unusedArguments]
theorem fact112 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  have _h182 : Nonempty (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) := TopologyByExample.SuslinParovicenkoZeroDim.nonempty
  have _h183 : Nonempty TopologyByExample.OnePointTodorcevicStrongS := inferInstance
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS)))
end conditionalProof113
open conditionalProof113 in
theorem conditionalWitness113 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (T2Space ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (¬(Finite ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(Countable ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (Cardinal.mk ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (∀ S : Set (Set ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (SequentialSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (SeqCompactSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (CompletelyNormalSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)), @OrderTopology ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SuslinParovicenkoZeroDim.Space (conditional113_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) :=
  ⟨(fact2 branchAxiom1), (fact7 branchAxiom1), (fact12 branchAxiom1), (fact24 branchAxiom1), (fact32 branchAxiom1), (fact39 branchAxiom1), (fact41 branchAxiom1), (fact44 branchAxiom1), (fact47 branchAxiom1), (fact48 branchAxiom1), (fact50 branchAxiom1), (fact53 branchAxiom1), (fact58 branchAxiom1), (fact61 branchAxiom1), (fact66 branchAxiom1), (fact73 branchAxiom1), (fact81 branchAxiom1), (fact23 branchAxiom1), (fact85 branchAxiom1), (fact86 branchAxiom1), (fact88 branchAxiom1), (fact90 branchAxiom1), (fact93 branchAxiom1), (fact96 branchAxiom1), (fact99 branchAxiom1), (fact101 branchAxiom1), (fact107 branchAxiom1), (fact109 branchAxiom1), (fact111 branchAxiom1), (fact112 branchAxiom1)⟩

namespace conditionalProof120
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.compactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  have _h2 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  propLogic4 (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.t2Space_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic4 (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (T2Space (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := TopologyByExample.Ostaszewski.not_sequentialSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic8 (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (SecondCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  propLogic10 (Finite (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.RealcompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic14 (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.RealcompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact0 branchAxiom1) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic3 (CompletelyRegularSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.RealcompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic119 _ _ («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  have _h24 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  propLogic39 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  propLogic38 (CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (Countable (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) (fact12 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ≤ Cardinal.continuum := TopologyByExample.Ostaszewski.cardinalityAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ≤ Cardinal.continuum :=
  propLogic52 _ _ («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.weightAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic52 _ _ («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic8 (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.hereditarilySeparableSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic52 _ _ («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic52 _ _ («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic115 _ _ _ _ («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact0 branchAxiom1) (fact2 branchAxiom1) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic57 (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact29 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-radial-reflection» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.seqCompactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic52 _ _ («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  have _h60 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  propLogic1 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.completelyNormalSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic25 (CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (CountablyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic30 (CountablyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact39 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  propLogic9 _ _ («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  propLogic37 (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (T2Space (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) (fact3 branchAxiom1) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic52 _ _ («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  have _h79 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  propLogic39 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  have _h83 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  propLogic39 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  propLogic10 (ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 (Finite (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (SecondCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) _ o.toPreorder) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  propLogic38 (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fun _ _ ↦ «conditional_rule.dyadic-countable-tightness-implies-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) (fact30 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 (TopologyByExample.CorsonCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic8 (TopologyByExample.CorsonCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.EberleinCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic1 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic3 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) (fact55 branchAxiom1)
end conditionalProof120
open conditionalProof120 in
theorem conditionalWitness120 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (T2Space (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) ∧ (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) :=
  ⟨(fact1 branchAxiom1), (fact3 branchAxiom1), (fact9 branchAxiom1), (fact14 branchAxiom1), (fact16 branchAxiom1), (fact18 branchAxiom1), (fact20 branchAxiom1), (fact23 branchAxiom1), (fact25 branchAxiom1), (fact26 branchAxiom1), (fact27 branchAxiom1), (fact28 branchAxiom1), (fact30 branchAxiom1), (fact32 branchAxiom1), (fact34 branchAxiom1), (fact35 branchAxiom1), (fact38 branchAxiom1), (fact41 branchAxiom1), (fact43 branchAxiom1), (fact42 branchAxiom1), (fact44 branchAxiom1), (fact45 branchAxiom1), (fact13 branchAxiom1), (fact47 branchAxiom1), (fact46 branchAxiom1), (fact49 branchAxiom1), (fact50 branchAxiom1), (fact53 branchAxiom1), (fact54 branchAxiom1), (fact56 branchAxiom1)⟩

namespace conditionalProof125
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.t2Space
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic3 (T1Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  have _h5 : Nonempty (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := inferInstance
  propLogic3 (TopologyByExample.HasClosedPoint (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (T1Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h11 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h10 : T2Space TopologyByExample.LongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) h11 (fact3 branchAxiom1)
    exact h10
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.LongRay :=
  propLogic3 (T1Space TopologyByExample.LongRay) (T2Space TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  have _h14 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic3 (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay)) (T1Space (OnePoint TopologyByExample.LongRay)) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.LongRay))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.compactSpace
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic1 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)) :=
  propLogic97 _ _ _ _ _ («conditional_rule.wedge-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact8 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic7 _ _ _ («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay))) (fact4 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)) :=
  propLogic98 _ _ _ _ _ («conditional_rule.wedge-t2» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact0 branchAxiom1) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic8 (∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic10 (SecondCountableTopology TopologyByExample.LongRay) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-second-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic10 (Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) (SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic36 _ _ («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-separable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic10 (Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.ConnectedFedorchuk.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) :=
  propLogic107 _ _ _ _ _ («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.longRay
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LongRay)) (h1 := h1)) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.LongRay))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay) :=
  propLogic19 (Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum) (CompactSpace (OnePoint TopologyByExample.LongRay)) (T2Space (OnePoint TopologyByExample.LongRay)) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay)) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.LongRay)) (h3 := h3)) (fact9 branchAxiom1) (fact12 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)) :=
  propLogic98 _ _ _ _ _ («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact25 branchAxiom1) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic10 (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) (PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-metrizable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic36 _ _ («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.LongRay))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic100 _ _ _ _ _ («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic3 (CountablyCompactSpace TopologyByExample.LongRay) (SeqCompactSpace TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic21 (CompactSpace TopologyByExample.LongRay) (CountablyCompactSpace TopologyByExample.LongRay) (LindelofSpace TopologyByExample.LongRay) (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay))) (fact38 branchAxiom1) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic22 _ _ _ («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay))) (fact5 branchAxiom1) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic100 _ _ _ _ _ («conditional_rule.wedge-first-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_sequentialSpace
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic10 (FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay)) (SequentialSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.LongRay))) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic100 _ _ _ _ _ («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-sequential» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay)) := by
  have h75 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay)) → (FirstCountableTopology (OnePoint TopologyByExample.LongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.LongRay
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.LongRay))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.LongRay))
  have h74 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay)) := propLogic87 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay)) (FirstCountableTopology (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) h75 (fact47 branchAxiom1) (fact41 branchAxiom1)
  exact h74
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic100 _ _ _ _ _ («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic4 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic75 (Cardinal.mk (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (TopologyByExample.RadialSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact0 branchAxiom1) (fact51 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic103 _ _ _ _ _ («conditional_rule.wedge-radial» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic55 (Cardinal.mk (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact8 branchAxiom1) (fact0 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic8 (FirstCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (SecondCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic10 (Finite (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (SecondCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := TopologyByExample.ConnectedFedorchuk.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic76 (Finite (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (SeqCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (h2 := h2)) (fact56 branchAxiom1) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic103 _ _ _ _ _ («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite TopologyByExample.LongRay) :=
  propLogic8 (CompactSpace TopologyByExample.LongRay) (Finite TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongRay))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LongRay :=
  propLogic23 (Finite TopologyByExample.LongRay) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LongRay) (SeqCompactSpace TopologyByExample.LongRay) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LongRay)) (h2 := h2)) (fact37 branchAxiom1) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.LongRay) :=
  propLogic3 (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.LongRay)) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LongRay))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)) :=
  propLogic105 _ _ _ _ _ («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.completelyNormalSpace
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic25 (CompletelyNormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h107 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h106 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) h107 (fact3 branchAxiom1)
    exact h106
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic70 _ _ _ _ («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay))) (fact66 branchAxiom1) (fact4 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.LongRay)) :=
  propLogic25 (CompletelyNormalSpace (OnePoint TopologyByExample.LongRay)) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.LongRay)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (OnePoint TopologyByExample.LongRay))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic106 _ _ _ _ _ («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact65 branchAxiom1) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace TopologyByExample.LongRay) :=
  propLogic21 (CompactSpace TopologyByExample.LongRay) (CountablyCompactSpace TopologyByExample.LongRay) (ParacompactSpace TopologyByExample.LongRay) (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongRay))) (fact38 branchAxiom1) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.LongRay))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)) :=
  propLogic97 _ _ _ _ _ («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact64 branchAxiom1) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LongRay) :=
  propLogic10 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LongRay) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LongRay))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic36 _ _ («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.LongRay))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic10 (TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) (PerfectlyNormalSpace TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic10 (DiscreteTopology TopologyByExample.LongRay) (TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay))) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic44 (DiscreteTopology TopologyByExample.LongRay) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay) (TopologyByExample.ScatteredSpace TopologyByExample.LongRay) (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongRay))) (fact78 branchAxiom1) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic36 _ _ («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.LongRay))) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-scattered» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic3 (PreconnectedSpace TopologyByExample.LongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay))) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic10 (IndiscreteTopology TopologyByExample.LongRay) (PerfectlyNormalSpace TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic30 (PreconnectedSpace TopologyByExample.LongRay) (IndiscreteTopology TopologyByExample.LongRay) (ZeroDimensionalSpace TopologyByExample.LongRay) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay))) (fact85 branchAxiom1) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay))) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic30 (PreconnectedSpace TopologyByExample.LongRay) (DiscreteTopology TopologyByExample.LongRay) (TotallyDisconnectedSpace TopologyByExample.LongRay) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay))) (fact85 branchAxiom1) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic8 (TotallyDisconnectedSpace TopologyByExample.LongRay) (TotallySeparatedSpace TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay))) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay))) (fact91 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact92 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic31 (ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) (fact13 branchAxiom1) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic33 _ _ _ _ («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay))) (fact4 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic66 (CompletelyRegularSpace (OnePoint TopologyByExample.LongRay)) (TopologyByExample.FSpace (OnePoint TopologyByExample.LongRay)) (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.LongRay)) (T2Space (OnePoint TopologyByExample.LongRay)) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.LongRay))) (fact95 branchAxiom1) (fact12 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic108 _ _ _ _ _ («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact96 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (CountablyCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic4 (CompactSpace (OnePoint TopologyByExample.LongRay)) (CountablyCompactSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.LongRay))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)) :=
  propLogic97 _ _ _ _ _ («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact98 branchAxiom1) (fact99 branchAxiom1)
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)) _ o.toPreorder) := by
  have h170 : (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)) _ o.toPreorder) → (CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)
    intro h1 h2
    let : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)) := h2
    first
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))
  have h163 : ¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)) _ o.toPreorder) := propLogic38 (CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)) _ o.toPreorder) (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) h170 (fact100 branchAxiom1) (fact59 branchAxiom1)
  exact h163
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic8 (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic10 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay)) (FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.LongRay))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic8 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.LongRay))) (fact103 branchAxiom1)
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic100 _ _ _ _ _ («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact104 branchAxiom1)
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic100 _ _ _ _ _ («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact103 branchAxiom1)
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.preconnectedSpace
@[nolint unusedArguments]
theorem fact108 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic143 _ _ _ («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay))) (fact39 branchAxiom1) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact109 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)) :=
  propLogic97 _ _ _ _ _ («conditional_rule.wedge-connected» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact107 branchAxiom1) (fact108 branchAxiom1)
end conditionalProof125
open conditionalProof125 in
theorem conditionalWitness125 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) ∧ (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) ∧ (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  ⟨(fact10 branchAxiom1), (fact13 branchAxiom1), (fact19 branchAxiom1), (fact22 branchAxiom1), (fact24 branchAxiom1), (fact30 branchAxiom1), (fact34 branchAxiom1), (fact21 branchAxiom1), (fact36 branchAxiom1), (fact42 branchAxiom1), (fact45 branchAxiom1), (fact46 branchAxiom1), (fact49 branchAxiom1), (fact53 branchAxiom1), (fact59 branchAxiom1), (fact63 branchAxiom1), (fact69 branchAxiom1), (fact70 branchAxiom1), (fact73 branchAxiom1), (fact74 branchAxiom1), (fact77 branchAxiom1), (fact83 branchAxiom1), (fact89 branchAxiom1), (fact94 branchAxiom1), (fact97 branchAxiom1), (fact101 branchAxiom1), (fact102 branchAxiom1), (fact105 branchAxiom1), (fact106 branchAxiom1), (fact109 branchAxiom1)⟩

namespace conditionalProof145
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.compactSpace
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.t2Space
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.t2Space
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact3 branchAxiom1 branchAxiom2) (fact4 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Finite TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic95 (Finite TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact6 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Finite ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact7 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.LexicographicCubeKappa.linearlyOrderable
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h13 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h12 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic4 (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) h13 (fact9 branchAxiom1 branchAxiom2)
    exact h12
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.LexicographicCubeKappa.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic54 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space))) (fact4 branchAxiom1 branchAxiom2) (fact10 branchAxiom1 branchAxiom2) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact12 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Countable ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic10 (Countable ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) (TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) (fact13 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Cardinal.mk ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)) ≤ Cardinal.continuum) :=
  propLogic11 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact16 branchAxiom1 branchAxiom2) (fact17 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) := TopologyByExample.CantorCubeOmegaOne.not_metrizableSpace
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact19 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic55 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.LexicographicCubeKappa.Space))) (fact1 branchAxiom1 branchAxiom2) (fact4 branchAxiom1 branchAxiom2) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h27 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h24 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic87 (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h27 (fact9 branchAxiom1 branchAxiom2) (fact21 branchAxiom1 branchAxiom2)
  exact h24
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∀ S : Set (Set ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic11 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact22 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.dyadicSpace
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic92 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact24 branchAxiom1 branchAxiom2) (fact19 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FirstCountableTopology ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact25 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  (TopologyByExample.CantorCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one) branchAxiom1
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic93 (CompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) (SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact27 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic10 (FrechetUrysohnSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact28 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact29 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CountablyCompactSpace TopologyByExample.CantorCubeOmegaOne.Space :=
  propLogic4 (CompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (CountablyCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact0 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SequentialSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic38 (CountablyCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (SequentialSpace TopologyByExample.CantorCubeOmegaOne.Space) (SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact31 branchAxiom1 branchAxiom2) (fact27 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SequentialSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact32 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic94 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-countable-tightness-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact24 branchAxiom1 branchAxiom2) (fact19 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact34 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact28 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SeqCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact27 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)) :=
  propLogic96 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact6 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeOmegaOne.Space) :=
  have _h59 : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) := TopologyByExample.CardinalArithmeticCases.power_aleph_one_implies_not_ch
  have h58 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1) := by
    classical
    tauto
  (TopologyByExample.CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch) h58
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h62 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h61 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic3 (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h62 (fact9 branchAxiom1 branchAxiom2)
    exact h61
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic25 (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space))) (fact40 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic28 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact39 branchAxiom1 branchAxiom2) (fact41 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic94 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact24 branchAxiom1 branchAxiom2) (fact19 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (PerfectlyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact43 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact44 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic37 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact3 branchAxiom1 branchAxiom2) (fact43 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact46 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact43 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact34 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact49 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic86 (CompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeOmegaOne.Space) (SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact27 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact51 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ZeroDimensionalSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ZeroDimensionalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact53 branchAxiom1 branchAxiom2) (fact54 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic25 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact6 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic32 (ExtremallyDisconnected TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact3 branchAxiom1 branchAxiom2) (fact56 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact57 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompletelyRegularSpace TopologyByExample.CantorCubeOmegaOne.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.CantorCubeOmegaOne.Space) (ZeroDimensionalSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact53 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic66 (CompletelyRegularSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.FSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact59 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact6 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact60 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeOmegaOne.Space, @OrderTopology TopologyByExample.CantorCubeOmegaOne.Space _ o.toPreorder) := by
  have h101 : (∃ o : LinearOrder TopologyByExample.CantorCubeOmegaOne.Space, @OrderTopology TopologyByExample.CantorCubeOmegaOne.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CantorCubeOmegaOne.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space)
  have h100 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeOmegaOne.Space, @OrderTopology TopologyByExample.CantorCubeOmegaOne.Space _ o.toPreorder) := propLogic8 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (∃ o : LinearOrder TopologyByExample.CantorCubeOmegaOne.Space, @OrderTopology TopologyByExample.CantorCubeOmegaOne.Space _ o.toPreorder) h101 (fact43 branchAxiom1 branchAxiom2)
  exact h100
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)), @OrderTopology ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)) _ o.toPreorder) :=
  propLogic80 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2) (fact62 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic8 (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicCubeKappa.Space))) (fact22 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact64 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.separableSpace
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact66 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic38 (∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (h2 := h2)) (fact67 branchAxiom1 branchAxiom2) (fact19 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact68 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic32 (TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact66 branchAxiom1 branchAxiom2) (fact19 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space))) (fact70 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PreconnectedSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) :=
  have _h118 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  have _h119 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
end conditionalProof145
open conditionalProof145 in
theorem conditionalWitness145 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : (CompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (T2Space ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(Finite ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)), @OrderTopology ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.LexicographicCubeKappa.Space)))) :=
  ⟨(fact2 branchAxiom1 branchAxiom2), (fact5 branchAxiom1 branchAxiom2), (fact8 branchAxiom1 branchAxiom2), (fact14 branchAxiom1 branchAxiom2), (fact15 branchAxiom1 branchAxiom2), (fact18 branchAxiom1 branchAxiom2), (fact20 branchAxiom1 branchAxiom2), (fact13 branchAxiom1 branchAxiom2), (fact23 branchAxiom1 branchAxiom2), (fact26 branchAxiom1 branchAxiom2), (fact30 branchAxiom1 branchAxiom2), (fact33 branchAxiom1 branchAxiom2), (fact35 branchAxiom1 branchAxiom2), (fact36 branchAxiom1 branchAxiom2), (fact37 branchAxiom1 branchAxiom2), (fact38 branchAxiom1 branchAxiom2), (fact42 branchAxiom1 branchAxiom2), (fact45 branchAxiom1 branchAxiom2), (fact47 branchAxiom1 branchAxiom2), (fact48 branchAxiom1 branchAxiom2), (fact50 branchAxiom1 branchAxiom2), (fact52 branchAxiom1 branchAxiom2), (fact55 branchAxiom1 branchAxiom2), (fact58 branchAxiom1 branchAxiom2), (fact61 branchAxiom1 branchAxiom2), (fact63 branchAxiom1 branchAxiom2), (fact65 branchAxiom1 branchAxiom2), (fact69 branchAxiom1 branchAxiom2), (fact71 branchAxiom1 branchAxiom2), (fact72 branchAxiom1 branchAxiom2)⟩

namespace conditionalProof146
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  have _h2 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic4 (CompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact0 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.t2Space
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic4 (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (T2Space (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact2 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.dyadicSpace
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) := TopologyByExample.CantorCubeOmegaOne.not_metrizableSpace
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic92 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact4 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SecondCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 (FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) (SecondCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact6 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact7 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Finite (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic10 (Finite (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) (fact8 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ZeroDimensionalSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompletelyRegularSpace TopologyByExample.CantorCubeOmegaOne.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.CantorCubeOmegaOne.Space) (ZeroDimensionalSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact10 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic119 _ _ («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  have _h20 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic39 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Countable (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic38 (CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Countable (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) (fact12 branchAxiom1 branchAxiom2) (fact13 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space ≤ Cardinal.continuum :=
  (TopologyByExample.CantorCubeOmegaOne.cardinalityAtMostContinuum_of_two_pow_aleph_one) branchAxiom2
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) ≤ Cardinal.continuum :=
  propLogic52 _ _ («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact15 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic52 _ _ («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact17 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact5 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.separableSpace
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic52 _ _ («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact20 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact20 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic52 _ _ («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact22 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact6 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  (TopologyByExample.CantorCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one) branchAxiom1
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic93 (CompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) (SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact0 branchAxiom1 branchAxiom2) (fact2 branchAxiom1 branchAxiom2) (fact25 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic10 (FrechetUrysohnSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact26 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact27 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CountablyCompactSpace TopologyByExample.CantorCubeOmegaOne.Space :=
  propLogic4 (CompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (CountablyCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact0 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SequentialSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic38 (CountablyCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (SequentialSpace TopologyByExample.CantorCubeOmegaOne.Space) (SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact29 branchAxiom1 branchAxiom2) (fact25 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact30 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic94 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-countable-tightness-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact4 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic111 _ _ _ _ («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact0 branchAxiom1 branchAxiom2) (fact2 branchAxiom1 branchAxiom2) (fact32 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact32 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact25 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  have _h60 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic1 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeOmegaOne.Space) :=
  have _h65 : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) := TopologyByExample.CardinalArithmeticCases.power_aleph_one_implies_not_ch
  have h64 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1) := by
    classical
    tauto
  (TopologyByExample.CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch) h64
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact37 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic94 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact4 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (PerfectlyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact39 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact40 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact39 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic37 (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (T2Space (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) (fact3 branchAxiom1 branchAxiom2) (fact42 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact32 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact44 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  have _h82 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic39 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  have _h86 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic39 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic10 (ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) (fact47 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Finite TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic95 (Finite TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact49 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) _ o.toPreorder) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact50 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic4 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.uniform-cone-dyadic» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact4 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic38 (∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (h2 := h2)) (fact22 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact53 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic32 (TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact20 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact55 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic1 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic3 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) (fact57 branchAxiom1 branchAxiom2)
end conditionalProof146
open conditionalProof146 in
theorem conditionalWitness146 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (T2Space (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  ⟨(fact1 branchAxiom1 branchAxiom2), (fact3 branchAxiom1 branchAxiom2), (fact9 branchAxiom1 branchAxiom2), (fact14 branchAxiom1 branchAxiom2), (fact16 branchAxiom1 branchAxiom2), (fact18 branchAxiom1 branchAxiom2), (fact19 branchAxiom1 branchAxiom2), (fact21 branchAxiom1 branchAxiom2), (fact23 branchAxiom1 branchAxiom2), (fact24 branchAxiom1 branchAxiom2), (fact28 branchAxiom1 branchAxiom2), (fact31 branchAxiom1 branchAxiom2), (fact33 branchAxiom1 branchAxiom2), (fact34 branchAxiom1 branchAxiom2), (fact35 branchAxiom1 branchAxiom2), (fact36 branchAxiom1 branchAxiom2), (fact38 branchAxiom1 branchAxiom2), (fact41 branchAxiom1 branchAxiom2), (fact43 branchAxiom1 branchAxiom2), (fact42 branchAxiom1 branchAxiom2), (fact45 branchAxiom1 branchAxiom2), (fact46 branchAxiom1 branchAxiom2), (fact13 branchAxiom1 branchAxiom2), (fact48 branchAxiom1 branchAxiom2), (fact47 branchAxiom1 branchAxiom2), (fact51 branchAxiom1 branchAxiom2), (fact52 branchAxiom1 branchAxiom2), (fact54 branchAxiom1 branchAxiom2), (fact56 branchAxiom1 branchAxiom2), (fact58 branchAxiom1 branchAxiom2)⟩

namespace conditionalProof147
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic1 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T1Space TopologyByExample.AlexandroffSquare :=
  propLogic3 (T1Space TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffSquare))) (fact1 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare :=
  have _h7 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  propLogic3 (TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare) (T1Space TopologyByExample.AlexandroffSquare) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.AlexandroffSquare))) (fact2 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.compactSpace
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  have _h10 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic4 (CompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact4 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)) :=
  propLogic97 _ _ _ _ _ («conditional_rule.wedge-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2) (fact6 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.t2Space
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic4 (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (T2Space (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact8 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)) :=
  propLogic98 _ _ _ _ _ («conditional_rule.wedge-t2» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact9 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SecondCountableTopology TopologyByExample.AlexandroffSquare) :=
  propLogic8 (FirstCountableTopology TopologyByExample.AlexandroffSquare) (SecondCountableTopology TopologyByExample.AlexandroffSquare) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare))) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact12 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic10 (Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) (SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) (fact13 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffSquare.not_countableChainCondition
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic8 (∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare))) (fact15 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact16 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic10 (Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) (fact17 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space ≤ Cardinal.continuum :=
  (TopologyByExample.CantorCubeOmegaOne.cardinalityAtMostContinuum_of_two_pow_aleph_one) branchAxiom2
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) ≤ Cardinal.continuum :=
  propLogic52 _ _ («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact19 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Cardinal.mk TopologyByExample.AlexandroffSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.alexandroffSquare
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.AlexandroffSquare = Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (h1 := h1)) (fact21 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)) ≤ Cardinal.continuum :=
  propLogic97 _ _ _ _ _ («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact20 branchAxiom1 branchAxiom2) (fact22 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic52 _ _ («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact24 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare :=
  propLogic19 (Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum) (CompactSpace TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (h3 := h3)) (fact6 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2) (fact22 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)) :=
  propLogic98 _ _ _ _ _ («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact25 branchAxiom1 branchAxiom2) (fact26 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic8 (FirstCountableTopology TopologyByExample.AlexandroffSquare) (TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare))) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact28 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic100 _ _ _ _ _ («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact15 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic100 _ _ _ _ _ («conditional_rule.wedge-first-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  (TopologyByExample.CantorCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one) branchAxiom1
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic93 (CompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) (SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact4 branchAxiom1 branchAxiom2) (fact8 branchAxiom1 branchAxiom2) (fact32 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic10 (FrechetUrysohnSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact33 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact34 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic107 _ _ _ _ _ («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact35 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CountablyCompactSpace TopologyByExample.CantorCubeOmegaOne.Space :=
  propLogic4 (CompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (CountablyCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact4 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SequentialSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic38 (CountablyCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (SequentialSpace TopologyByExample.CantorCubeOmegaOne.Space) (SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact37 branchAxiom1 branchAxiom2) (fact32 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact38 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic103 _ _ _ _ _ («conditional_rule.wedge-sequential» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact39 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.dyadicSpace
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) := TopologyByExample.CantorCubeOmegaOne.not_metrizableSpace
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic94 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-countable-tightness-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact41 branchAxiom1 branchAxiom2) (fact42 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic111 _ _ _ _ («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact4 branchAxiom1 branchAxiom2) (fact8 branchAxiom1 branchAxiom2) (fact43 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic107 _ _ _ _ _ («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact44 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact43 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic103 _ _ _ _ _ («conditional_rule.wedge-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact46 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact32 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic103 _ _ _ _ _ («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact48 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : SeqCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.seqCompactSpace
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Finite TopologyByExample.AlexandroffSquare) :=
  propLogic10 (Finite TopologyByExample.AlexandroffSquare) (SecondCountableTopology TopologyByExample.AlexandroffSquare) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.AlexandroffSquare))) (fact12 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare :=
  propLogic23 (Finite TopologyByExample.AlexandroffSquare) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare) (SeqCompactSpace TopologyByExample.AlexandroffSquare) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffSquare)) (h2 := h2)) (fact50 branchAxiom1 branchAxiom2) (fact51 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)) :=
  propLogic105 _ _ _ _ _ («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact52 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeOmegaOne.Space) :=
  have _h91 : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) := TopologyByExample.CardinalArithmeticCases.power_aleph_one_implies_not_ch
  have h90 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1) := by
    classical
    tauto
  (TopologyByExample.CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch) h90
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact54 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare) :=
  propLogic27 (TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare) (SeqCompactSpace TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.AlexandroffSquare))) (fact1 branchAxiom1 branchAxiom2) (fact50 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic106 _ _ _ _ _ («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact55 branchAxiom1 branchAxiom2) (fact56 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic8 (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) (PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare))) (fact58 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact59 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare) :=
  propLogic37 (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare))) (fact1 branchAxiom1 branchAxiom2) (fact58 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact61 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic100 _ _ _ _ _ («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact58 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic10 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.AlexandroffSquare))) (fact16 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact64 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic10 (DiscreteTopology TopologyByExample.AlexandroffSquare) (LocallyConnectedSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare))) (fact67 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Subsingleton TopologyByExample.AlexandroffSquare) :=
  propLogic8 (DiscreteTopology TopologyByExample.AlexandroffSquare) (Subsingleton TopologyByExample.AlexandroffSquare) (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.AlexandroffSquare))) (fact68 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) :=
  propLogic92 (TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) (Subsingleton TopologyByExample.AlexandroffSquare) (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare))) (fact66 branchAxiom1 branchAxiom2) (fact69 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-scattered» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact70 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic4 (TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare))) (fact66 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 (PreconnectedSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare))) (fact72 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic10 (IndiscreteTopology TopologyByExample.AlexandroffSquare) (PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare))) (fact59 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic30 (PreconnectedSpace TopologyByExample.AlexandroffSquare) (IndiscreteTopology TopologyByExample.AlexandroffSquare) (ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare))) (fact73 branchAxiom1 branchAxiom2) (fact74 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact75 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic30 (PreconnectedSpace TopologyByExample.AlexandroffSquare) (DiscreteTopology TopologyByExample.AlexandroffSquare) (TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.AlexandroffSquare))) (fact73 branchAxiom1 branchAxiom2) (fact68 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic8 (TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) (TotallySeparatedSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare))) (fact77 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact78 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic31 (ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) (fact10 branchAxiom1 branchAxiom2) (fact79 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.FSpace TopologyByExample.AlexandroffSquare) :=
  propLogic50 (CompactSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare) (TopologyByExample.FSpace TopologyByExample.AlexandroffSquare) (Finite TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.AlexandroffSquare)) (h4 := h4)) (fact6 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2) (fact51 branchAxiom1 branchAxiom2) (fact56 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic108 _ _ _ _ _ («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact81 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)) _ o.toPreorder) := by
  have h141 : (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)) _ o.toPreorder) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))
  have h140 : ¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)) _ o.toPreorder) h141 (fact63 branchAxiom1 branchAxiom2)
  exact h140
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic8 (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) (fact30 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.separableSpace
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact85 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic38 (∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (h2 := h2)) (fact86 branchAxiom1 branchAxiom2) (fact42 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact87 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic107 _ _ _ _ _ («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact88 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic32 (TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact85 branchAxiom1 branchAxiom2) (fact42 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact90 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  propLogic107 _ _ _ _ _ («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact91 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic1 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic3 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) (fact93 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)) :=
  propLogic97 _ _ _ _ _ («conditional_rule.wedge-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.AlexandroffSquare))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact94 branchAxiom1 branchAxiom2) (fact73 branchAxiom1 branchAxiom2)
end conditionalProof147
open conditionalProof147 in
theorem conditionalWitness147 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : (CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) ∧ (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) ∧ (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.AlexandroffSquare))) :=
  ⟨(fact7 branchAxiom1 branchAxiom2), (fact10 branchAxiom1 branchAxiom2), (fact14 branchAxiom1 branchAxiom2), (fact18 branchAxiom1 branchAxiom2), (fact23 branchAxiom1 branchAxiom2), (fact27 branchAxiom1 branchAxiom2), (fact29 branchAxiom1 branchAxiom2), (fact17 branchAxiom1 branchAxiom2), (fact30 branchAxiom1 branchAxiom2), (fact31 branchAxiom1 branchAxiom2), (fact36 branchAxiom1 branchAxiom2), (fact40 branchAxiom1 branchAxiom2), (fact45 branchAxiom1 branchAxiom2), (fact47 branchAxiom1 branchAxiom2), (fact49 branchAxiom1 branchAxiom2), (fact53 branchAxiom1 branchAxiom2), (fact57 branchAxiom1 branchAxiom2), (fact60 branchAxiom1 branchAxiom2), (fact62 branchAxiom1 branchAxiom2), (fact63 branchAxiom1 branchAxiom2), (fact65 branchAxiom1 branchAxiom2), (fact71 branchAxiom1 branchAxiom2), (fact76 branchAxiom1 branchAxiom2), (fact80 branchAxiom1 branchAxiom2), (fact82 branchAxiom1 branchAxiom2), (fact83 branchAxiom1 branchAxiom2), (fact84 branchAxiom1 branchAxiom2), (fact89 branchAxiom1 branchAxiom2), (fact92 branchAxiom1 branchAxiom2), (fact95 branchAxiom1 branchAxiom2)⟩

namespace conditionalProof149
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic1 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.t2Space
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T1Space TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic3 (T1Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact1 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  have _h7 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic3 (TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T1Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact2 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.compactSpace
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  have _h10 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic4 (CompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact4 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.compactSpace
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) :=
  propLogic40 _ _ _ _ _ («conditional_rule.wedge-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2) (fact6 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.t2Space
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic4 (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (T2Space (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact8 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) :=
  propLogic41 _ _ _ _ _ («conditional_rule.wedge-t2» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact9 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.ConnectedLexicographicCubeKappa.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic55 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact6 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SecondCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic8 (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (SecondCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact12 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic42 _ _ _ _ _ («conditional_rule.wedge-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact13 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic10 (Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) (fact14 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.ConnectedLexicographicCubeKappa.linearlyOrderable
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h29 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h28 : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic4 (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) h29 (fact16 branchAxiom1 branchAxiom2)
    exact h28
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic54 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact1 branchAxiom1 branchAxiom2) (fact17 branchAxiom1 branchAxiom2) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic42 _ _ _ _ _ («conditional_rule.wedge-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact18 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic10 (Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) (fact19 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ≤ Cardinal.continuum) :=
  propLogic48 _ _ _ _ _ («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic52 _ _ («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact22 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) :=
  propLogic41 _ _ _ _ _ («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact23 branchAxiom1 branchAxiom2) (fact24 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic8 (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact12 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic42 _ _ _ _ _ («conditional_rule.wedge-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact26 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h45 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h44 : ¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic87 (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) h45 (fact16 branchAxiom1 branchAxiom2) (fact12 branchAxiom1 branchAxiom2)
  exact h44
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic48 _ _ _ _ _ («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact28 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic48 _ _ _ _ _ («conditional_rule.wedge-first-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact12 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic73 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact1 branchAxiom1 branchAxiom2) (fact24 branchAxiom1 branchAxiom2) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic10 (FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact31 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic48 _ _ _ _ _ («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact32 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic42 _ _ _ _ _ («conditional_rule.wedge-sequential» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact31 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
  have h59 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h58 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := propLogic87 (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) h59 (fact16 branchAxiom1 branchAxiom2) (fact12 branchAxiom1 branchAxiom2)
  exact h58
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic48 _ _ _ _ _ («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact35 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.dyadicSpace
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) := TopologyByExample.CantorCubeOmegaOne.not_metrizableSpace
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic94 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-countable-tightness-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact37 branchAxiom1 branchAxiom2) (fact38 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact39 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic43 _ _ _ _ _ («conditional_rule.wedge-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact40 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  (TopologyByExample.CantorCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one) branchAxiom1
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact42 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic43 _ _ _ _ _ («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact43 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) :=
  propLogic46 _ _ _ _ _ («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact45 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeOmegaOne.Space) :=
  have _h78 : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) := TopologyByExample.CardinalArithmeticCases.power_aleph_one_implies_not_ch
  have h77 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1) := by
    classical
    tauto
  (TopologyByExample.CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch) h77
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact47 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h82 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h81 : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic3 (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) h82 (fact16 branchAxiom1 branchAxiom2)
    exact h81
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic25 (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact49 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic47 _ _ _ _ _ («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact48 branchAxiom1 branchAxiom2) (fact50 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic4 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact6 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic30 (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact52 branchAxiom1 branchAxiom2) (fact12 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic42 _ _ _ _ _ («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact53 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
  have h93 : (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h92 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := propLogic61 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) h93 (fact6 branchAxiom1 branchAxiom2) (fact16 branchAxiom1 branchAxiom2) (fact12 branchAxiom1 branchAxiom2)
  exact h92
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic42 _ _ _ _ _ («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact55 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic94 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact37 branchAxiom1 branchAxiom2) (fact38 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact57 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic117 _ _ _ _ _ («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact58 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic10 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact18 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic42 _ _ _ _ _ («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact60 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic37 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ «conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact24 branchAxiom1 branchAxiom2) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic42 _ _ _ _ _ («conditional_rule.wedge-scattered» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact62 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.preconnectedSpace
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h112 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h111 : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic17 (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) h112 (fact16 branchAxiom1 branchAxiom2) (fact64 branchAxiom1 branchAxiom2)
    exact h111
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic30 (LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact65 branchAxiom1 branchAxiom2) (fact53 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic42 _ _ _ _ _ («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact66 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(DiscreteTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic10 (DiscreteTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact62 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TotallyDisconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic30 (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (DiscreteTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TotallyDisconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact64 branchAxiom1 branchAxiom2) (fact68 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TotallySeparatedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic8 (TotallyDisconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TotallySeparatedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact69 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic42 _ _ _ _ _ («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact70 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic31 (ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) (fact10 branchAxiom1 branchAxiom2) (fact71 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.RealcompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic14 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.RealcompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact6 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompletelyRegularSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.RealcompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact73 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic66 (CompletelyRegularSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) (T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact74 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2) (fact45 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic51 _ _ _ _ _ («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact75 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) _ o.toPreorder) := by
  have h134 : (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) _ o.toPreorder) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
  have h133 : ¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) _ o.toPreorder) h134 (fact59 branchAxiom1 branchAxiom2)
  exact h133
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic8 (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) (fact29 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic37 (Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact24 branchAxiom1 branchAxiom2) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic8 (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact79 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic48 _ _ _ _ _ («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact80 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  propLogic48 _ _ _ _ _ («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact79 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic1 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic3 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) (fact83 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) :=
  propLogic40 _ _ _ _ _ («conditional_rule.wedge-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact84 branchAxiom1 branchAxiom2) (fact64 branchAxiom1 branchAxiom2)
end conditionalProof149
open conditionalProof149 in
theorem conditionalWitness149 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : (CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) :=
  ⟨(fact7 branchAxiom1 branchAxiom2), (fact10 branchAxiom1 branchAxiom2), (fact15 branchAxiom1 branchAxiom2), (fact20 branchAxiom1 branchAxiom2), (fact21 branchAxiom1 branchAxiom2), (fact25 branchAxiom1 branchAxiom2), (fact27 branchAxiom1 branchAxiom2), (fact19 branchAxiom1 branchAxiom2), (fact29 branchAxiom1 branchAxiom2), (fact30 branchAxiom1 branchAxiom2), (fact33 branchAxiom1 branchAxiom2), (fact34 branchAxiom1 branchAxiom2), (fact36 branchAxiom1 branchAxiom2), (fact41 branchAxiom1 branchAxiom2), (fact44 branchAxiom1 branchAxiom2), (fact46 branchAxiom1 branchAxiom2), (fact51 branchAxiom1 branchAxiom2), (fact54 branchAxiom1 branchAxiom2), (fact56 branchAxiom1 branchAxiom2), (fact59 branchAxiom1 branchAxiom2), (fact61 branchAxiom1 branchAxiom2), (fact63 branchAxiom1 branchAxiom2), (fact67 branchAxiom1 branchAxiom2), (fact72 branchAxiom1 branchAxiom2), (fact76 branchAxiom1 branchAxiom2), (fact77 branchAxiom1 branchAxiom2), (fact78 branchAxiom1 branchAxiom2), (fact81 branchAxiom1 branchAxiom2), (fact82 branchAxiom1 branchAxiom2), (fact85 branchAxiom1 branchAxiom2)⟩

namespace conditionalProof157
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  have _h2 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic4 (CompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact0 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.t2Space
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic4 (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (T2Space (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact2 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.dyadicSpace
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) := TopologyByExample.CantorCubeOmegaOne.not_metrizableSpace
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic92 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact4 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SecondCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 (FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) (SecondCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact6 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact7 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Finite (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic10 (Finite (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) (fact8 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ZeroDimensionalSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompletelyRegularSpace TopologyByExample.CantorCubeOmegaOne.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.CantorCubeOmegaOne.Space) (ZeroDimensionalSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact10 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic119 _ _ («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  have _h20 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic39 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Countable (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic38 (CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Countable (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) (fact12 branchAxiom1 branchAxiom2) (fact13 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space ≤ Cardinal.continuum :=
  (TopologyByExample.CantorCubeOmegaOne.cardinalityAtMostContinuum_of_two_pow_aleph_one) branchAxiom2
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) ≤ Cardinal.continuum :=
  propLogic52 _ _ («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact15 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic52 _ _ («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact17 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact5 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.separableSpace
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic52 _ _ («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact20 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact20 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic52 _ _ («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact22 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact6 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic30 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-radial-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact4 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic10 (FrechetUrysohnSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact25 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact26 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic94 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-countable-tightness-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact4 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SequentialSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) (SequentialSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact28 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact29 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic111 _ _ _ _ («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact0 branchAxiom1 branchAxiom2) (fact2 branchAxiom1 branchAxiom2) (fact28 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact28 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space :=
  (TopologyByExample.CantorCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one) branchAxiom1
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic52 _ _ («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact33 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  have _h58 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic1 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeOmegaOne.Space) :=
  have _h63 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) := TopologyByExample.CardinalCharacteristics.splittingNumber_eq_aleph_one_of_ch
  have h62 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1) := by
    classical
    tauto
  (TopologyByExample.CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch) h62
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact36 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic94 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact4 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (PerfectlyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact38 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact39 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact38 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic37 (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (T2Space (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) (fact3 branchAxiom1 branchAxiom2) (fact41 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact28 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact43 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  have _h80 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic39 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  have _h84 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic39 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic10 (ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) (fact46 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Finite TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic95 (Finite TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact48 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) _ o.toPreorder) :=
  propLogic102 _ _ («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact49 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic4 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.uniform-cone-dyadic» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact4 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic38 (∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (h2 := h2)) (fact22 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact52 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic32 (TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact20 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic104 _ _ («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact54 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic1 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic3 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) (fact56 branchAxiom1 branchAxiom2)
end conditionalProof157
open conditionalProof157 in
theorem conditionalWitness157 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (T2Space (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  ⟨(fact1 branchAxiom1 branchAxiom2), (fact3 branchAxiom1 branchAxiom2), (fact9 branchAxiom1 branchAxiom2), (fact14 branchAxiom1 branchAxiom2), (fact16 branchAxiom1 branchAxiom2), (fact18 branchAxiom1 branchAxiom2), (fact19 branchAxiom1 branchAxiom2), (fact21 branchAxiom1 branchAxiom2), (fact23 branchAxiom1 branchAxiom2), (fact24 branchAxiom1 branchAxiom2), (fact27 branchAxiom1 branchAxiom2), (fact30 branchAxiom1 branchAxiom2), (fact31 branchAxiom1 branchAxiom2), (fact32 branchAxiom1 branchAxiom2), (fact34 branchAxiom1 branchAxiom2), (fact35 branchAxiom1 branchAxiom2), (fact37 branchAxiom1 branchAxiom2), (fact40 branchAxiom1 branchAxiom2), (fact42 branchAxiom1 branchAxiom2), (fact41 branchAxiom1 branchAxiom2), (fact44 branchAxiom1 branchAxiom2), (fact45 branchAxiom1 branchAxiom2), (fact13 branchAxiom1 branchAxiom2), (fact47 branchAxiom1 branchAxiom2), (fact46 branchAxiom1 branchAxiom2), (fact50 branchAxiom1 branchAxiom2), (fact51 branchAxiom1 branchAxiom2), (fact53 branchAxiom1 branchAxiom2), (fact55 branchAxiom1 branchAxiom2), (fact57 branchAxiom1 branchAxiom2)⟩

namespace conditionalProof162
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : CompactSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : CompactSpace TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : CompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact0 branchAxiom1 branchAxiom2 branchAxiom3) (fact1 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : T2Space TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.t2Space
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : T2Space TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : T2Space ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact3 branchAxiom1 branchAxiom2 branchAxiom3) (fact4 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Finite TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic95 (Finite TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact6 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Finite ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact7 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : T1Space TopologyByExample.CantorCubeOmegaOne.Space :=
  propLogic3 (T1Space TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact3 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : T1Space TopologyByExample.Helly.Space :=
  propLogic3 (T1Space TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space))) (fact4 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : T1Space ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact9 branchAxiom1 branchAxiom2 branchAxiom3) (fact10 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space))) (fact12 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space))) (fact14 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic10 (Countable TopologyByExample.Helly.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space))) (fact16 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic44 (Countable TopologyByExample.Helly.Space) (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (DiscreteTopology TopologyByExample.Helly.Space) (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1)) (fact15 branchAxiom1 branchAxiom2 branchAxiom3) (fact17 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Helly.Space) :=
  propLogic21 (DiscreteTopology TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Helly.Space))) (fact13 branchAxiom1 branchAxiom2 branchAxiom3) (fact18 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact19 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Countable ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic31 (Countable ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) (T1Space ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) (fact11 branchAxiom1 branchAxiom2 branchAxiom3) (fact20 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space ≤ Cardinal.continuum) :=
  (TopologyByExample.CantorCubeOmegaOne.not_cardinalityAtMostContinuum_of_two_pow_aleph_one_ne) branchAxiom3
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Cardinal.mk ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) :=
  propLogic13 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact22 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1)) (fact25 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogic19 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h3 := h3)) (fact1 branchAxiom1 branchAxiom2 branchAxiom3) (fact4 branchAxiom1 branchAxiom2 branchAxiom3) (fact26 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact24 branchAxiom1 branchAxiom2 branchAxiom3) (fact27 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) := TopologyByExample.CantorCubeOmegaOne.not_metrizableSpace
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact29 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.separableSpace
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact31 branchAxiom1 branchAxiom2 branchAxiom3) (fact14 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact31 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ∀ S : Set (Set ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact33 branchAxiom1 branchAxiom2 branchAxiom3) (fact15 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.dyadicSpace
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic92 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact35 branchAxiom1 branchAxiom2 branchAxiom3) (fact29 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(FirstCountableTopology ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact36 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic30 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-radial-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact35 branchAxiom1 branchAxiom2 branchAxiom3) (fact29 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic10 (FrechetUrysohnSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact38 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact39 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(SequentialSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic73 (Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space ≤ Cardinal.continuum) (SequentialSpace TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact3 branchAxiom1 branchAxiom2 branchAxiom3) (fact24 branchAxiom1 branchAxiom2 branchAxiom3) (fact22 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(SequentialSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact41 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic94 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-countable-tightness-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact35 branchAxiom1 branchAxiom2 branchAxiom3) (fact29 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact43 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact38 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space :=
  (TopologyByExample.CantorCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one) branchAxiom1
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic4 (FirstCountableTopology TopologyByExample.Helly.Space) (FrechetUrysohnSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space))) (fact47 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space))) (fact48 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 (CompactSpace TopologyByExample.Helly.Space) (CountablyCompactSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space))) (fact1 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic17 (CountablyCompactSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (SeqCompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space))) (fact49 branchAxiom1 branchAxiom2 branchAxiom3) (fact50 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : SeqCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact46 branchAxiom1 branchAxiom2 branchAxiom3) (fact51 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)) :=
  propLogic96 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact6 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeOmegaOne.Space) :=
  (TopologyByExample.CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch) branchAxiom2
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogic25 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space))) (fact26 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic28 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact54 branchAxiom1 branchAxiom2 branchAxiom3) (fact55 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic94 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact35 branchAxiom1 branchAxiom2 branchAxiom3) (fact29 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (PerfectlyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact57 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact58 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic37 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact3 branchAxiom1 branchAxiom2 branchAxiom3) (fact57 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact60 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact57 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact43 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact63 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic37 (Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space ≤ Cardinal.continuum) (TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact24 branchAxiom1 branchAxiom2 branchAxiom3) (fact22 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact65 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 (LocallyConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space))) (fact13 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic8 (CompletelyNormalSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space))) (fact68 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic30 (LocallyConnectedSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (ZeroDimensionalSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space))) (fact67 branchAxiom1 branchAxiom2 branchAxiom3) (fact69 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(ZeroDimensionalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact70 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic25 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact6 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic32 (ExtremallyDisconnected TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact3 branchAxiom1 branchAxiom2 branchAxiom3) (fact72 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact73 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ZeroDimensionalSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : CompletelyRegularSpace TopologyByExample.CantorCubeOmegaOne.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.CantorCubeOmegaOne.Space) (ZeroDimensionalSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact75 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic66 (CompletelyRegularSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.FSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact76 branchAxiom1 branchAxiom2 branchAxiom3) (fact3 branchAxiom1 branchAxiom2 branchAxiom3) (fact6 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact77 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeOmegaOne.Space, @OrderTopology TopologyByExample.CantorCubeOmegaOne.Space _ o.toPreorder) := by
  have h126 : (∃ o : LinearOrder TopologyByExample.CantorCubeOmegaOne.Space, @OrderTopology TopologyByExample.CantorCubeOmegaOne.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CantorCubeOmegaOne.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space)
  have h125 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeOmegaOne.Space, @OrderTopology TopologyByExample.CantorCubeOmegaOne.Space _ o.toPreorder) := propLogic8 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (∃ o : LinearOrder TopologyByExample.CantorCubeOmegaOne.Space, @OrderTopology TopologyByExample.CantorCubeOmegaOne.Space _ o.toPreorder) h126 (fact57 branchAxiom1 branchAxiom2 branchAxiom3)
  exact h125
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder) :=
  propLogic80 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact0 branchAxiom1 branchAxiom2 branchAxiom3) (fact1 branchAxiom1 branchAxiom2 branchAxiom3) (fact79 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic10 (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space))) (fact69 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) :=
  propLogic31 (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.Helly.Space))) (fact47 branchAxiom1 branchAxiom2 branchAxiom3) (fact81 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact82 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic38 (∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (h2 := h2)) (fact33 branchAxiom1 branchAxiom2 branchAxiom3) (fact29 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact84 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic32 (TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact31 branchAxiom1 branchAxiom2 branchAxiom3) (fact29 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space))) (fact86 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(PreconnectedSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) :=
  have _h143 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  have _h144 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.Helly.Space)))
end conditionalProof162
open conditionalProof162 in
theorem conditionalWitness162 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : (CompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (T2Space ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(Finite ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.Helly.Space)))) :=
  ⟨(fact2 branchAxiom1 branchAxiom2 branchAxiom3), (fact5 branchAxiom1 branchAxiom2 branchAxiom3), (fact8 branchAxiom1 branchAxiom2 branchAxiom3), (fact21 branchAxiom1 branchAxiom2 branchAxiom3), (fact23 branchAxiom1 branchAxiom2 branchAxiom3), (fact28 branchAxiom1 branchAxiom2 branchAxiom3), (fact30 branchAxiom1 branchAxiom2 branchAxiom3), (fact32 branchAxiom1 branchAxiom2 branchAxiom3), (fact34 branchAxiom1 branchAxiom2 branchAxiom3), (fact37 branchAxiom1 branchAxiom2 branchAxiom3), (fact40 branchAxiom1 branchAxiom2 branchAxiom3), (fact42 branchAxiom1 branchAxiom2 branchAxiom3), (fact44 branchAxiom1 branchAxiom2 branchAxiom3), (fact45 branchAxiom1 branchAxiom2 branchAxiom3), (fact52 branchAxiom1 branchAxiom2 branchAxiom3), (fact53 branchAxiom1 branchAxiom2 branchAxiom3), (fact56 branchAxiom1 branchAxiom2 branchAxiom3), (fact59 branchAxiom1 branchAxiom2 branchAxiom3), (fact61 branchAxiom1 branchAxiom2 branchAxiom3), (fact62 branchAxiom1 branchAxiom2 branchAxiom3), (fact64 branchAxiom1 branchAxiom2 branchAxiom3), (fact66 branchAxiom1 branchAxiom2 branchAxiom3), (fact71 branchAxiom1 branchAxiom2 branchAxiom3), (fact74 branchAxiom1 branchAxiom2 branchAxiom3), (fact78 branchAxiom1 branchAxiom2 branchAxiom3), (fact80 branchAxiom1 branchAxiom2 branchAxiom3), (fact83 branchAxiom1 branchAxiom2 branchAxiom3), (fact85 branchAxiom1 branchAxiom2 branchAxiom3), (fact87 branchAxiom1 branchAxiom2 branchAxiom3), (fact88 branchAxiom1 branchAxiom2 branchAxiom3)⟩

end TopologyByExample.Generated.SliceCheckConditionalCompactHausdorff06
